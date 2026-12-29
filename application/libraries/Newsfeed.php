<?php
defined('BASEPATH') OR exit('No direct script access allowed');

/**
 * Headlines from other papers' RSS feeds, kept in application/cache/newsfeed.json.
 * Only title, short excerpt, source, date and link are kept; the article stays with the paper.
 */
class Newsfeed {

	const PER_SOURCE = 12;
	const RETRY_SECONDS = 600; // wait after an attempt in which feeds failed

	private $config;
	private $file;

	public function __construct()
	{
		$CI =& get_instance();
		$CI->config->load('newsfeed', TRUE);
		$this->config = $CI->config->item('newsfeed');
		$this->file = APPPATH.'cache/newsfeed.json';
	}

	public function enabled()
	{
		return $this->config['newsfeed_enabled'] && function_exists('curl_multi_init') && function_exists('simplexml_load_string');
	}

	/** Cached items, newest first within each source, sources taking turns. */
	public function items($limit)
	{
		$data = $this->read();
		$groups = array();
		foreach($this->config['newsfeed_sources'] as $source)
			if(!empty($data['sources'][$source['url']])) $groups[] = $data['sources'][$source['url']];

		$items = $seen = array();
		for($i = 0; $i < self::PER_SOURCE; $i++)
			foreach($groups as $group)
				if(isset($group[$i]) && !isset($seen[$group[$i]['title']]))
				{
					$seen[$group[$i]['title']] = TRUE;
					$items[] = $group[$i];
				}
		$items = array_slice($items, 0, $limit);
		usort($items, function($a, $b){ return $b['time'] - $a['time']; });
		return $items;
	}

	public function is_stale()
	{
		$data = $this->read();
		return time() >= $data['next'];
	}

	/** Reads the feeds again. A feed that fails keeps its previous items. */
	public function refresh()
	{
		$lock = @fopen($this->file.'.lock', 'c');
		if(!$lock || !flock($lock, LOCK_EX | LOCK_NB)) return;

		$data = $this->read();
		$failed = FALSE;
		$fresh = array();
		$bodies = $this->download();
		foreach($this->config['newsfeed_sources'] as $source)
		{
			$url = $source['url'];
			$items = $this->parse($bodies[$url], $source);
			if($items === FALSE)
			{
				$failed = TRUE;
				log_message('error', 'Newsfeed: could not read '.$url);
				$items = isset($data['sources'][$url]) ? $data['sources'][$url] : array();
			}
			$fresh[$url] = $items;
		}

		$next = time() + ($failed ? self::RETRY_SECONDS : 60 * $this->config['newsfeed_minutes']);
		$json = json_encode(array('next' => $next, 'sources' => $fresh));
		$temp = $this->file.'.tmp';
		if($json !== FALSE && file_put_contents($temp, $json) !== FALSE) rename($temp, $this->file);
		flock($lock, LOCK_UN);
		fclose($lock);
	}

	private function read()
	{
		$data = is_file($this->file) ? json_decode(file_get_contents($this->file), TRUE) : NULL;
		return isset($data['next'], $data['sources']) ? $data : array('next' => 0, 'sources' => array());
	}

	private function download()
	{
		$multi = curl_multi_init();
		$handles = array();
		foreach($this->config['newsfeed_sources'] as $source)
		{
			$handle = curl_init($source['url']);
			curl_setopt_array($handle, array(
				CURLOPT_RETURNTRANSFER => TRUE,
				CURLOPT_FOLLOWLOCATION => TRUE,
				CURLOPT_MAXREDIRS => 3,
				CURLOPT_CONNECTTIMEOUT => 4,
				CURLOPT_TIMEOUT => 8,
				CURLOPT_ENCODING => '',
				CURLOPT_USERAGENT => 'Mozilla/5.0 (compatible; RSS reader)',
				CURLOPT_PROTOCOLS => CURLPROTO_HTTP | CURLPROTO_HTTPS,
				CURLOPT_REDIR_PROTOCOLS => CURLPROTO_HTTP | CURLPROTO_HTTPS,
			));
			curl_multi_add_handle($multi, $handle);
			$handles[$source['url']] = $handle;
		}
		do {
			$status = curl_multi_exec($multi, $running);
			if($running) curl_multi_select($multi, 1);
		} while($running && $status === CURLM_OK);

		$bodies = array();
		foreach($handles as $url => $handle)
		{
			$bodies[$url] = curl_getinfo($handle, CURLINFO_HTTP_CODE) === 200 ? curl_multi_getcontent($handle) : '';
			curl_multi_remove_handle($multi, $handle);
			curl_close($handle);
		}
		curl_multi_close($multi);
		return $bodies;
	}

	/** @return array|false FALSE when the text is not a readable feed */
	private function parse($body, $source)
	{
		$previous = libxml_use_internal_errors(TRUE);
		$xml = $body ? simplexml_load_string(trim($body), 'SimpleXMLElement', LIBXML_NOCDATA | LIBXML_NONET) : FALSE;
		libxml_clear_errors();
		libxml_use_internal_errors($previous);
		if(!$xml || !isset($xml->channel->item)) return FALSE;

		$timezone = new DateTimeZone('Asia/Ho_Chi_Minh');
		$items = array();
		foreach($xml->channel->item as $item)
		{
			$title = $this->plain($item->title);
			$link = trim((string) $item->link);
			if($title === '' || !preg_match('~^https?://~i', $link)) continue;
			if($this->contains($title, $this->config['newsfeed_exclude'])) continue;
			if(isset($source['only']) && !$this->contains($title, $source['only'])) continue;
			try { $date = new DateTime($this->plain($item->pubDate), $timezone); }
			catch(Exception $e) { continue; }

			$items[] = array(
				'title' => $title,
				'link' => $link,
				'excerpt' => $this->shorten($this->plain($item->description), 150),
				'source' => $source['name'],
				'time' => $date->getTimestamp(),
				'date' => $date->setTimezone($timezone)->format('d/m/Y H:i'),
			);
		}
		usort($items, function($a, $b){ return $b['time'] - $a['time']; });
		return array_slice($items, 0, self::PER_SOURCE);
	}

	private function plain($html)
	{
		$text = html_entity_decode(strip_tags(str_replace('<', ' <', (string) $html)), ENT_QUOTES, 'UTF-8');
		return trim(preg_replace('/\s+/u', ' ', str_replace("\xC2\xA0", ' ', $text)));
	}

	private function shorten($text, $length)
	{
		if(mb_strlen($text, 'UTF-8') <= $length) return $text;
		$cut = mb_substr($text, 0, $length, 'UTF-8');
		$space = mb_strrpos($cut, ' ', 0, 'UTF-8');
		return rtrim($space ? mb_substr($cut, 0, $space, 'UTF-8') : $cut, ' ,.;:').'…';
	}

	private function contains($text, $words)
	{
		$text = mb_strtolower($text, 'UTF-8');
		foreach($words as $word)
			if(mb_strpos($text, $word, 0, 'UTF-8') !== FALSE) return TRUE;
		return FALSE;
	}
}
