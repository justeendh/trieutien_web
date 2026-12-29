<?php
	/* Headlines from other papers. $feedLimit: how many. Shows the cached list at once;
	   when it is out of date the browser asks for a fresh one in the background. */
	$feedItems = $this->newsfeed->items($feedLimit);
	$feedStale = !isset($feedFresh) && $this->newsfeed->is_stale();
?>
<div class="newsfeed" data-limit="<?php echo (int) $feedLimit; ?>"<?php if($feedStale) echo ' data-stale'; ?>>
	<?php if($feedItems) { ?>
	<div class="newsfeed-head">
		<h3 class="text-secondary-font">Điểm tin từ các báo</h3>
		<p>Tin tự động cập nhật. Bấm vào tin để đọc bài gốc trên trang của từng báo.</p>
	</div>
	<div class="newsfeed-grid">
		<?php foreach($feedItems as $item) { ?>
		<a class="newsfeed-item" href="<?php echo html_escape($item['link']); ?>" target="_blank" rel="noopener nofollow">
			<span class="newsfeed-meta"><strong><?php echo html_escape($item['source']); ?></strong> <time><?php echo html_escape($item['date']); ?></time></span>
			<span class="newsfeed-title"><?php echo html_escape($item['title']); ?></span>
			<span class="newsfeed-excerpt"><?php echo html_escape($item['excerpt']); ?></span>
			<span class="newsfeed-source">Theo <?php echo html_escape($item['source']); ?> <i class="fa fa-external-link"></i></span>
		</a>
		<?php } ?>
	</div>
	<?php } ?>
</div>
<?php if($feedStale) { ?>
<script>
	$(function(){
		$('.newsfeed[data-stale]').each(function(){
			var box = $(this);
			$.get('newsfeed', { limit: box.data('limit') }, function(html){ if($.trim(html)) box.replaceWith(html); });
		});
	});
</script>
<?php } ?>
