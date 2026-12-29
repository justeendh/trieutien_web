<?php
	$isEdit = $viewData['ACTION_EDIT'] == "true";
	$formUrl = $isEdit ? 'admin/manage/modifyuser-module-user?id='.urlencode($contentModel->USERNAME) : 'admin/manage/adduser-module-user';
?>
<form action="admin/manage/saveuser-module-user" method="post" accept-charset="utf-8" class="ed-form ed-narrow" data-edit-form="<?php echo html_escape($formUrl); ?>">
<?php
	$this->load->view('admin/edit_header', array('editBar' => array(
		'title' => $contentModel->FULL_NAME,
		'listUrl' => 'admin/manage/listuser-module-user',
		'listName' => 'Người dùng',
		'addUrl' => 'admin/manage/adduser-module-user'
	)));
?>
	<input type="hidden" name="ACTION_EDIT" value="<?php echo $viewData['ACTION_EDIT']; ?>">
	<input type="hidden" name="LAST_LOGIN" value="<?php echo html_escape($contentModel->LAST_LOGIN); ?>">
	<input type="hidden" name="IS_ADMIN" value="<?php echo html_escape($contentModel->IS_ADMIN); ?>">
	<section class="ed-card">
		<h2>Tài khoản</h2>
		<div class="form-group">
			<label for="FULL_NAME">Tên người dùng <span class="ed-req">*</span></label>
			<input type="text" id="FULL_NAME" name="FULL_NAME" value="<?php echo html_escape($contentModel->FULL_NAME); ?>" class="form-control" required>
		</div>
		<div class="form-group">
			<label for="USERNAME">Tên đăng nhập <?php if(!$isEdit) { ?><span class="ed-req">*</span><?php } ?></label>
			<input type="text" id="USERNAME" name="USERNAME" value="<?php echo html_escape($contentModel->USERNAME); ?>" class="form-control" autocomplete="off" <?php echo $isEdit ? 'readonly' : 'required'; ?>>
			<?php if($isEdit) { ?><p class="ed-help">Không thể đổi tên đăng nhập.</p><?php } ?>
		</div>
	</section>
	<section class="ed-card">
		<h2>Mật khẩu</h2>
		<div class="form-group">
			<label for="NEW_PASSWORD"><?php echo $isEdit ? 'Mật khẩu mới' : 'Mật khẩu <span class="ed-req">*</span>'; ?></label>
			<div class="ed-password">
				<input type="password" id="NEW_PASSWORD" name="NEW_PASSWORD" value="" class="form-control" autocomplete="new-password" <?php if(!$isEdit) echo 'required'; ?>>
				<button type="button" class="btn btn-default" data-edit-show-password="#NEW_PASSWORD">Hiện</button>
			</div>
			<?php if($isEdit) { ?><p class="ed-help">Để trống nếu không muốn đổi.</p><?php } ?>
		</div>
	</section>
</form>
