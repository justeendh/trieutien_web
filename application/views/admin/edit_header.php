<?php
	/* Sticky title/action bar and messages of an edit form.
	   $editBar: title, listUrl, listName, optional addUrl, viewUrl */
	$isEdit = $viewData['ACTION_EDIT'] == "true";
	$errors = validation_errors();
?>
<div class="ed-bar">
	<div class="ed-bar-title">
		<a href="<?php echo $editBar['listUrl']; ?>" class="ed-back" title="Quay lại danh sách"><i class="fa fa-arrow-left"></i></a>
		<div>
			<div class="ed-crumb"><a href="<?php echo $editBar['listUrl']; ?>"><?php echo html_escape($editBar['listName']); ?></a> / <?php echo $isEdit ? 'Chỉnh sửa' : 'Thêm mới'; ?></div>
			<h1><?php echo html_escape($editBar['title'] != "" ? $editBar['title'] : ($isEdit ? '(Chưa có tên)' : 'Thêm mới')); ?></h1>
		</div>
	</div>
	<div class="ed-actions">
		<span class="ed-status" role="status" hidden><i class="fa fa-circle"></i> Chưa lưu</span>
		<?php if($isEdit && isset($editBar['viewUrl'])) { ?>
			<a href="<?php echo $editBar['viewUrl']; ?>" target="_blank" class="btn btn-default ed-optional"><i class="fa fa-external-link"></i> Xem trang</a>
		<?php } ?>
		<?php if($isEdit && isset($editBar['addUrl'])) { ?>
			<a href="<?php echo $editBar['addUrl']; ?>" class="btn btn-default ed-optional"><i class="fa fa-plus"></i> Thêm mới</a>
		<?php } ?>
		<button type="button" class="btn btn-default" data-edit-reset disabled>Bỏ thay đổi</button>
		<?php if($isEdit) { ?>
			<button type="submit" name="SAVE_AND_STAY" value="1" class="btn btn-default">Lưu &amp; sửa tiếp</button>
		<?php } ?>
		<button type="submit" class="btn btn-primary" title="Ctrl + S"><i class="fa fa-check"></i> Lưu</button>
	</div>
</div>
<?php if($errors != "") { ?>
<div class="ed-errors" role="alert" data-edit-errors>
	<strong>Chưa lưu được. Vui lòng kiểm tra lại:</strong>
	<?php echo $errors; ?>
</div>
<?php } ?>
