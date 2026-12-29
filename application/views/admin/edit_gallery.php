<?php /* Detail photos. $gallery: images, uploadUrl, deleteUrl, name */ ?>
<section class="ed-card ed-gallery">
	<h2>Hình ảnh chi tiết <span class="ed-count"><?php echo count($gallery['images']); ?></span></h2>
	<p class="ed-help">Ảnh được lưu ngay khi tải lên, không cần bấm Lưu.</p>
	<div class="dropzone" data-edit-upload="<?php echo $gallery['uploadUrl']; ?>"></div>
	<?php if(count($gallery['images']) > 0) { ?>
	<div class="ed-photos" data-toggle="lightbox-gallery">
		<?php foreach($gallery['images'] as $image) { ?>
		<figure>
			<a href="<?php echo html_escape($image->IMAGE_URL); ?>" class="gallery-link" title="<?php echo html_escape($gallery['name']); ?>">
				<img loading="lazy" src="thumbnail/img?imageurl=<?php echo urlencode(default_value($image->IMAGE_URL, 'img/no-image.jpg')); ?>&amp;width=500" alt="<?php echo html_escape($gallery['name']); ?>">
			</a>
			<a href="<?php echo $gallery['deleteUrl'].'&amp;id='.$image->ID; ?>" class="ed-photo-delete" title="Xoá ảnh" aria-label="Xoá ảnh"
				onclick="return confirm('Xoá ảnh này? Không thể hoàn tác.');"><i class="fa fa-trash-o"></i></a>
		</figure>
		<?php } ?>
	</div>
	<?php } ?>
</section>
