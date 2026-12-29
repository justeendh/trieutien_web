<?php
	$module = $contentModel->ID_MODULE;
	$formUrl = $viewData['ACTION_EDIT'] == "true"
		? 'admin/manage/modifyimage-module-'.$module.'?id='.$contentModel->ID
		: 'admin/manage/addimage-module-'.$module;
?>
<form action="admin/manage/saveimage-module-<?php echo $contentModel->ID_MODULE; ?>" method="post" accept-charset="utf-8" class="ed-form" data-edit-form="<?php echo $formUrl; ?>">
<?php
	$this->load->view('admin/edit_header', array('editBar' => array(
		'title' => $contentModel->NAME_IMG,
		'listUrl' => 'admin/manage/elements-module-'.$module,
		'listName' => $moduleName,
		'addUrl' => 'admin/manage/addimage-module-'.$module,
	)));
?>
	<input type="hidden" name="langQuery" value="<?php echo html_escape($langQuery); ?>">
	<input type="hidden" name="ACTION_EDIT" value="<?php echo $viewData['ACTION_EDIT']; ?>">
	<input type="hidden" name="ID" value="<?php echo html_escape($contentModel->ID); ?>">
	<input type="hidden" name="IMAGE_URL" value="<?php echo html_escape($contentModel->IMAGE_URL); ?>">
	<input type="hidden" name="ID_MODULE" value="<?php echo html_escape($contentModel->ID_MODULE); ?>">
	<input type="hidden" name="SORT_INDEX" value="<?php echo html_escape($contentModel->SORT_INDEX); ?>">
	<input type="hidden" name="DATE_CREATED" value="<?php echo html_escape($contentModel->DATE_CREATED); ?>">
	<input type="hidden" name="USER_CREATED" value="<?php echo html_escape($contentModel->USER_CREATED); ?>">
	<div class="ed-grid">
		<div class="ed-main">
			<section class="ed-card">
				<h2>Thông tin</h2>
			<div class="form-group">
				<label for="NAME_IMG">Tên <span class="ed-req">*</span></label>
				<input type="text" id="NAME_IMG" name="NAME_IMG" value="<?php echo html_escape($contentModel->NAME_IMG); ?>" class="form-control" required maxlength="255">
			</div>
			<div class="form-group">
				<label for="URL_LINK_IMG">Liên kết khi bấm vào</label>
				<input type="text" id="URL_LINK_IMG" name="URL_LINK_IMG" value="<?php echo html_escape($contentModel->URL_LINK_IMG); ?>" class="form-control" maxlength="255" placeholder="https://">
				<p class="ed-help">Để trống nếu không cần mở trang nào.</p>
			</div>
			</section>
			<section class="ed-card">
				<h2>Dòng thông tin thêm</h2>
				<p class="ed-help">Hiện dưới tên, ví dụ trên slide trang chủ. Dòng để trống sẽ không hiện.</p>
			<div class="form-group">
				<label for="INFO_1">Dòng 1</label>
				<input type="text" id="INFO_1" name="INFO_1" value="<?php echo html_escape($contentModel->INFO_1); ?>" class="form-control" maxlength="255">
			</div>
			<div class="form-group">
				<label for="INFO_2">Dòng 2</label>
				<input type="text" id="INFO_2" name="INFO_2" value="<?php echo html_escape($contentModel->INFO_2); ?>" class="form-control" maxlength="255">
			</div>
			<div class="form-group">
				<label for="INFO_3">Dòng 3</label>
				<input type="text" id="INFO_3" name="INFO_3" value="<?php echo html_escape($contentModel->INFO_3); ?>" class="form-control" maxlength="255">
			</div>
			</section>
		</div>
		<aside class="ed-side">
			<section class="ed-card">
				<h2>Hiển thị</h2>
				<label class="ed-toggle" for="VISIBLE_IMG">
					<span>Hiện trên website<small>Tắt để ẩn mục này khỏi khách truy cập</small></span>
					<span class="switch switch-primary"><input type="checkbox" id="VISIBLE_IMG" name="VISIBLE_IMG" value="1" <?php if($contentModel->VISIBLE_IMG == "1") echo "checked"; ?>><span></span></span>
				</label>
				<?php if (strpos($moduleAllowAction, 'MANAGE_GROUP') !== false) $this->load->view('admin/edit_group'); ?>
			</section>
			<section class="ed-card">
				<h2>Ảnh đại diện</h2>
				<?php $this->load->view("cropimage", array('cropImageModal' => array(
					"CurrentImage" => default_value($contentModel->IMAGE_URL, 'img/no-image.jpg'),
					"CurrentInputName" => "IMAGE_URL",
					"JQModalContainerSelector" => "",
					"FileInputID" => "file_article_avt_select", "TargetUpdate" => "avt_target_article",
					"TargetInputUpdate" => "IMAGE_ARTICLE_UPLOAD", "InitTargetInputUpdateVal" => default_value($contentModel->IMAGE_URL, 'img/no-image.jpg'),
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
	if($moduleType == 3 && $viewData['ACTION_EDIT'] == "true") {
		$queryPhotos = $this->db->query("SELECT * FROM hd_images WHERE ID_MODULE = ? AND REF_ID = ?", array($module.'_ref_'.$contentModel->ID, $contentModel->ID));
		$this->load->view('admin/edit_gallery', array('gallery' => array(
			'images' => $queryPhotos->result(),
			'uploadUrl' => 'admin/manage/dropzoneupload-module-'.$module.'?id='.$contentModel->ID,
			'deleteUrl' => 'admin/manage/deleteimagedetail-module-'.$module.'?refid='.$contentModel->ID,
			'name' => $contentModel->NAME_IMG
		)));
	}
?>
