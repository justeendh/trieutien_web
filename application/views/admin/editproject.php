<?php
	$module = $contentModel->ID_MODULE;
	$formUrl = $viewData['ACTION_EDIT'] == "true"
		? 'admin/manage/modifyproject-module-'.$module.'?id='.$contentModel->ID_PRJ
		: 'admin/manage/addproject-module-'.$module;
?>
<form action="admin/manage/saveproject-module-<?php echo $contentModel->ID_MODULE; ?>" method="post" accept-charset="utf-8" class="ed-form" data-edit-form="<?php echo $formUrl; ?>">
<?php
	$this->load->view('admin/edit_header', array('editBar' => array(
		'title' => $contentModel->NAME_PRJ,
		'listUrl' => 'admin/manage/elements-module-'.$module,
		'listName' => $moduleName,
		'addUrl' => 'admin/manage/addproject-module-'.$module,
		'viewUrl' => 'detail-project/du-an/'.friendlyName($contentModel->NAME_PRJ).'-viewpost-'.$contentModel->ID_PRJ,
	)));
?>
	<input type="hidden" name="langQuery" value="<?php echo html_escape($langQuery); ?>">
	<input type="hidden" name="ACTION_EDIT" value="<?php echo $viewData['ACTION_EDIT']; ?>">
	<input type="hidden" name="ID_PRJ" value="<?php echo html_escape($contentModel->ID_PRJ); ?>">
	<input type="hidden" name="IMAGE_PRJ" value="<?php echo html_escape($contentModel->IMAGE_PRJ); ?>">
	<input type="hidden" name="ID_MODULE" value="<?php echo html_escape($contentModel->ID_MODULE); ?>">
	<input type="hidden" name="DATE_CREATED" value="<?php echo html_escape($contentModel->DATE_CREATED); ?>">
	<input type="hidden" name="USER_CREATED" value="<?php echo html_escape($contentModel->USER_CREATED); ?>">
	<input type="hidden" name="CONTENT_PRJ" value="<?php echo html_escape($contentModel->CONTENT_PRJ); ?>">
	<div class="ed-grid">
		<div class="ed-main">
			<section class="ed-card">
				<h2>Thông tin dự án</h2>
			<div class="form-group">
				<label for="NAME_PRJ">Tên dự án <span class="ed-req">*</span></label>
				<input type="text" id="NAME_PRJ" name="NAME_PRJ" value="<?php echo html_escape($contentModel->NAME_PRJ); ?>" class="form-control" required maxlength="255">
			</div>
			<div class="form-group">
				<label for="HOST_PRJ">Chủ đầu tư <span class="ed-req">*</span></label>
				<input type="text" id="HOST_PRJ" name="HOST_PRJ" value="<?php echo html_escape($contentModel->HOST_PRJ); ?>" class="form-control" required maxlength="255">
			</div>
			<div class="ed-row">
			<div class="form-group">
				<label for="LOCATION_PRJ">Địa điểm thi công <span class="ed-req">*</span></label>
				<input type="text" id="LOCATION_PRJ" name="LOCATION_PRJ" value="<?php echo html_escape($contentModel->LOCATION_PRJ); ?>" class="form-control" required maxlength="255">
			</div>
			<div class="form-group">
				<label for="YEAR_PRJ">Thời gian khởi công <span class="ed-req">*</span></label>
				<input type="text" id="YEAR_PRJ" name="YEAR_PRJ" value="<?php echo html_escape($contentModel->YEAR_PRJ); ?>" class="form-control" required maxlength="255" placeholder="Ví dụ: 2024">
			</div>
			</div>
			</section>
			<section class="ed-card">
				<h2>Mô tả</h2>
				<label for="DESC_PRJ" class="sr-only">Mô tả dự án</label>
				<textarea id="DESC_PRJ" name="DESC_PRJ"><?php echo html_escape($contentModel->DESC_PRJ); ?></textarea>
			</section>
		</div>
		<aside class="ed-side">
			<section class="ed-card">
				<h2>Hiển thị</h2>
				<label class="ed-toggle" for="VISIBLE_PRJ">
					<span>Hiện trên website<small>Tắt để ẩn mục này khỏi khách truy cập</small></span>
					<span class="switch switch-primary"><input type="checkbox" id="VISIBLE_PRJ" name="VISIBLE_PRJ" value="1" <?php if($contentModel->VISIBLE_PRJ == "1") echo "checked"; ?>><span></span></span>
				</label>
				<?php $this->load->view('admin/edit_group'); ?>
			</section>
			<section class="ed-card">
				<h2>Ảnh đại diện</h2>
				<?php $this->load->view("cropimage", array('cropImageModal' => array(
					"CurrentImage" => default_value($contentModel->IMAGE_PRJ, 'img/no-image.jpg'),
					"CurrentInputName" => "IMAGE_PRJ",
					"JQModalContainerSelector" => "",
					"FileInputID" => "file_article_avt_select", "TargetUpdate" => "avt_target_article",
					"TargetInputUpdate" => "IMAGE_ARTICLE_UPLOAD", "InitTargetInputUpdateVal" => default_value($contentModel->IMAGE_PRJ, 'img/no-image.jpg'),
					"ImageID" => "imagearticleImage", "ImageCssClass" => "", "JQModalSelector" => "imagearticle",
					"ViewMode" => 2, "NoImageUrl" => "img/no-image.jpg",
					"NameCrop" => "Cắt hình ảnh", "aspectRatio" => $moduleImageRatio, "HeightImage" => $moduleImageHeight,
					"WidthImage" => $moduleImageWidth,
					"ClearButtonID" => "btn_clearimage"
				))); ?>
			</section>
			<?php $this->load->view('admin/edit_meta'); ?>
		</aside>
	</div>
</form>

<?php
	if($viewData['ACTION_EDIT'] == "true") {
		$queryPhotos = $this->db->query("SELECT * FROM hd_images WHERE ID_MODULE = ? AND REF_ID = ?", array($module.'_ref_'.$contentModel->ID_PRJ, $contentModel->ID_PRJ));
		$this->load->view('admin/edit_gallery', array('gallery' => array(
			'images' => $queryPhotos->result(),
			'uploadUrl' => 'admin/manage/dropzoneupload-module-'.$module.'?id='.$contentModel->ID_PRJ,
			'deleteUrl' => 'admin/manage/deleteimageprjdetail-module-'.$module.'?refid='.$contentModel->ID_PRJ,
			'name' => $contentModel->NAME_PRJ
		)));
	}
?>

<script>
	CKEDITOR.replace('DESC_PRJ', { height: 260, toolbar: [['Bold', 'Italic', 'Underline'], ['NumberedList', 'BulletedList'], ['Link', 'Unlink'], ['RemoveFormat', 'Undo', 'Redo'], ['Maximize']] });
</script>
