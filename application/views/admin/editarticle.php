<?php
	$module = $contentModel->ID_MODULE;
	$formUrl = $viewData['ACTION_EDIT'] == "true"
		? 'admin/manage/modifyarticle-module-'.$module.'?arid='.$contentModel->ID_AR
		: 'admin/manage/addarticle-module-'.$module;
?>
<form action="admin/manage/savearticle-module-<?php echo $contentModel->ID_MODULE; ?>" method="post" accept-charset="utf-8" class="ed-form" data-edit-form="<?php echo $formUrl; ?>">
<?php
	$this->load->view('admin/edit_header', array('editBar' => array(
		'title' => $contentModel->NAME_AR,
		'listUrl' => 'admin/manage/elements-module-'.$module,
		'listName' => $moduleName,
		'addUrl' => 'admin/manage/addarticle-module-'.$module,
		'viewUrl' => 'detail-article/'.$module.'/'.friendlyName($contentModel->NAME_AR).'-viewpost-'.$contentModel->ID_AR,
	)));
?>
	<input type="hidden" name="langQuery" value="<?php echo html_escape($langQuery); ?>">
	<input type="hidden" name="ACTION_EDIT" value="<?php echo $viewData['ACTION_EDIT']; ?>">
	<input type="hidden" name="ID_AR" value="<?php echo html_escape($contentModel->ID_AR); ?>">
	<input type="hidden" name="IMAGE_AR" value="<?php echo html_escape($contentModel->IMAGE_AR); ?>">
	<input type="hidden" name="ID_MODULE" value="<?php echo html_escape($contentModel->ID_MODULE); ?>">
	<input type="hidden" name="SORT_INDEX" value="<?php echo html_escape($contentModel->SORT_INDEX); ?>">
	<input type="hidden" name="DATE_CREATED" value="<?php echo html_escape($contentModel->DATE_CREATED); ?>">
	<input type="hidden" name="USER_CREATED" value="<?php echo html_escape($contentModel->USER_CREATED); ?>">
	<div class="ed-grid">
		<div class="ed-main">
			<section class="ed-card">
				<h2>Nội dung</h2>
			<div class="form-group">
				<label for="NAME_AR">Tiêu đề <span class="ed-req">*</span></label>
				<input type="text" id="NAME_AR" name="NAME_AR" value="<?php echo html_escape($contentModel->NAME_AR); ?>" class="form-control" required maxlength="255">
			</div>
			<div class="form-group">
				<label for="DESC_AR">Mô tả ngắn</label>
				<textarea id="DESC_AR" name="DESC_AR" class="form-control" rows="4" data-edit-count><?php echo html_escape($contentModel->DESC_AR); ?></textarea>
				<p class="ed-help">Hiện ở danh sách bài viết và khi chia sẻ liên kết.</p>
			</div>
			<?php if (strpos($moduleAllowAction, 'EDIT_CONTENT') !== false) { ?>
			<div class="form-group">
				<label for="CONTENT_AR">Nội dung chi tiết</label>
				<textarea id="CONTENT_AR" name="CONTENT_AR"><?php echo html_escape($contentModel->CONTENT_AR); ?></textarea>
			</div>
			<?php } else { ?>
			<input type="hidden" name="CONTENT_AR" value="<?php echo html_escape($contentModel->CONTENT_AR); ?>">
			<?php } ?>
			</section>
		</div>
		<aside class="ed-side">
			<section class="ed-card">
				<h2>Hiển thị</h2>
				<label class="ed-toggle" for="VISIBLE_AR">
					<span>Hiện trên website<small>Tắt để ẩn mục này khỏi khách truy cập</small></span>
					<span class="switch switch-primary"><input type="checkbox" id="VISIBLE_AR" name="VISIBLE_AR" value="1" <?php if($contentModel->VISIBLE_AR == "1") echo "checked"; ?>><span></span></span>
				</label>
				<?php if (strpos($moduleAllowAction, 'MANAGE_GROUP') !== false) $this->load->view('admin/edit_group'); ?>
			</section>
			<section class="ed-card">
				<h2>Ảnh đại diện</h2>
				<?php $this->load->view("cropimage", array('cropImageModal' => array(
					"CurrentImage" => default_value($contentModel->IMAGE_AR, 'img/no-image.jpg'),
					"CurrentInputName" => "IMAGE_AR",
					"JQModalContainerSelector" => "",
					"FileInputID" => "file_article_avt_select", "TargetUpdate" => "avt_target_article",
					"TargetInputUpdate" => "IMAGE_ARTICLE_UPLOAD", "InitTargetInputUpdateVal" => default_value($contentModel->IMAGE_AR, 'img/no-image.jpg'),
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

<script>
	if(document.querySelector('textarea#CONTENT_AR')) CKEDITOR.replace('CONTENT_AR', { height: 480 });
</script>
