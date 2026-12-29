<div class="form-group">
	<label for="GROUP_ID">Danh mục</label>
	<select id="GROUP_ID" name="GROUP_ID" class="select-chosen" data-placeholder="Chọn danh mục..">
		<option value=""></option>
		<?php
			$queryGroups = $this->db->query("SELECT * FROM hd_groups WHERE ID_MODULE = ? ORDER BY SORT_INDEX", array($contentModel->ID_MODULE));
			foreach ($queryGroups->result() as $row) {
		?>
		<option <?php if($contentModel->GROUP_ID == $row->ID_GR) echo 'selected'; ?> value="<?php echo $row->ID_GR; ?>"><?php echo html_escape($row->NAME_GR); ?></option>
		<?php } ?>
	</select>
</div>
