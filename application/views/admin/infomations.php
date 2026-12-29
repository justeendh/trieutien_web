<?php
	// Short texts first, then the rich text blocks and the download link.
	$fields = array('text' => array(), 'block' => array());
	foreach ($contentModel as $item) {
		if($item->VISIBLE_EDIT == 1) $fields[$item->TYPE_INFO == 1 ? 'text' : 'block'][] = $item;
	}
?>
<form action="admin/manage/saveinfomations-module-info" method="post" class="ed-form" data-edit-form="admin/manage/infomations-module-info">
	<div class="ed-bar">
		<div class="ed-bar-title">
			<div>
				<div class="ed-crumb">Cài đặt website, bản <?php echo $langQuery == 'En-US' ? 'tiếng Anh' : 'tiếng Việt'; ?></div>
				<h1>Thông tin chung</h1>
			</div>
		</div>
		<div class="ed-actions">
			<span class="ed-status" role="status" hidden><i class="fa fa-circle"></i> Chưa lưu</span>
			<button type="button" class="btn btn-default" data-edit-reset disabled>Bỏ thay đổi</button>
			<button type="submit" class="btn btn-primary" title="Ctrl + S"><i class="fa fa-check"></i> Lưu</button>
		</div>
	</div>

	<section class="ed-card">
		<h2>Thông tin công ty</h2>
		<div class="ed-cols">
			<?php foreach ($fields['text'] as $item) { ?>
			<div class="form-group">
				<label for="<?php echo $item->KEY_INFO; ?>"><?php echo $item->NAME_INFO; ?></label>
				<input type="text" class="form-control" autocomplete="off" id="<?php echo $item->KEY_INFO; ?>" name="<?php echo $item->KEY_INFO; ?>" value="<?php echo html_escape($item->VAL_INFO); ?>">
			</div>
			<?php } ?>
		</div>
	</section>

	<?php foreach ($fields['block'] as $item) { $key = $item->KEY_INFO; ?>
	<section class="ed-card">
		<h2><label for="<?php echo $key; ?>"><?php echo $item->NAME_INFO; ?></label></h2>
		<?php if($item->TYPE_INFO == 4) { ?>
		<div class="ed-password">
			<input type="text" class="form-control" id="<?php echo $key; ?>" name="<?php echo $key; ?>" placeholder="https://" value="<?php echo html_escape($item->VAL_INFO); ?>">
			<button type="button" class="btn btn-default" data-edit-browse="#<?php echo $key; ?>"><i class="fa fa-folder-open-o"></i> Chọn file</button>
		</div>
		<p class="ed-help">Dùng chung cho cả hai ngôn ngữ.</p>
		<?php } else { ?>
		<textarea id="<?php echo $key; ?>" name="<?php echo $key; ?>"><?php echo html_escape($item->VAL_INFO); ?></textarea>
		<script>
			CKEDITOR.replace('<?php echo $key; ?>', { height: 180, toolbar:
				<?php if($item->TYPE_INFO == 3) { ?>[['VideoEmbed', 'Video']]
				<?php } else { ?>[['Bold', 'Italic', 'Underline'], ['NumberedList', 'BulletedList'], ['Link', 'Unlink'], ['RemoveFormat', 'Undo', 'Redo'], ['Maximize']]<?php } ?>
			});
		</script>
		<?php } ?>
	</section>
	<?php } ?>
</form>
