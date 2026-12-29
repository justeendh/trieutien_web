<?php if($contentModel->DATE_CREATED != "") { ?>
<section class="ed-card ed-meta">
	<h2>Lịch sử</h2>
	<dl>
		<dt>Ngày tạo</dt>
		<dd><?php echo date('d/m/Y H:i', strtotime($contentModel->DATE_CREATED)); ?><small><?php echo html_escape($contentModel->USER_CREATED); ?></small></dd>
		<?php if($contentModel->DATE_MODIFIED != "") { ?>
		<dt>Cập nhật gần nhất</dt>
		<dd><?php echo date('d/m/Y H:i', strtotime($contentModel->DATE_MODIFIED)); ?><small><?php echo html_escape($contentModel->USER_MODIFIED); ?></small></dd>
		<?php } ?>
	</dl>
</section>
<?php } ?>
