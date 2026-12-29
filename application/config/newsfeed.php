<?php
defined('BASEPATH') OR exit('No direct script access allowed');

/*
 * Automatic industry news (RSS). To add a paper, copy a line and change its name and URL.
 * 'only' (optional): keep an item only if its title contains one of these words.
 */
$config['newsfeed_enabled'] = TRUE;
$config['newsfeed_minutes'] = 60; // how often the feeds are read again

$building_words = array('xây', 'kiến trúc', 'thiết kế', 'nội thất', 'nhà phố', 'biệt thự', 'cải tạo', 'công trình', 'quy hoạch', 'hạ tầng', 'khởi công', 'đô thị', 'nhà ở', 'vật liệu', 'khoảng trống', 'góc ngắm', 'cảnh quan', 'cầu ', 'cao tốc');

$config['newsfeed_sources'] = array(
	array('name' => 'Báo Xây dựng',      'url' => 'https://baoxaydung.vn/rss/xay-dung.rss'),
	array('name' => 'Tạp chí Kiến trúc', 'url' => 'https://www.tapchikientruc.com.vn/feed'),
	array('name' => 'VnExpress',         'url' => 'https://vnexpress.net/rss/bat-dong-san.rss', 'only' => $building_words),
	array('name' => 'Tuổi Trẻ',          'url' => 'https://tuoitre.vn/rss/nha-dat.rss', 'only' => $building_words),
);

// Titles containing one of these words are skipped (mostly sales announcements).
$config['newsfeed_exclude'] = array('mở bán', 'ra mắt', 'đặc quyền', 'môi giới', 'giá bán', 'chiết khấu');
