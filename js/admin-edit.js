// Shared behaviour of the admin edit forms (views using admin/edit_header).
(function ($) {
    var form = $('[data-edit-form]');
    if (!form.length) return;

    var dirty = false, leaving = false;

    function setDirty() {
        if (dirty) return;
        dirty = true;
        form.find('.ed-status').prop('hidden', false);
        form.find('[data-edit-reset]').prop('disabled', false);
    }

    form.on('input change', ':input', setDirty);
    if (window.CKEDITOR) {
        CKEDITOR.on('instanceReady', function (e) {
            e.editor.on('change', setDirty);
        });
    }
    // A form that came back with errors still holds unsaved input.
    if (form.find('[data-edit-errors]').length) setDirty();

    $(window).on('beforeunload', function () {
        if (dirty && !leaving) return 'Thay đổi chưa được lưu.';
    });

    form.on('submit', function (e) {
        if (leaving) { e.preventDefault(); return; }
        leaving = true;
        // Disable after the browser has read which button was pressed.
        setTimeout(function () { form.find('.ed-actions .btn').prop('disabled', true); }, 0);
    });

    form.find('[data-edit-reset]').on('click', function () {
        if (!confirm('Bỏ mọi thay đổi chưa lưu?')) return;
        leaving = true;
        window.location = form.data('edit-form');
    });

    function saveShortcut(e) {
        form.find('.ed-actions [type=submit]').last().click();
        if (e) e.preventDefault();
    }
    $(document).on('keydown', function (e) {
        if ((e.ctrlKey || e.metaKey) && e.which === 83) saveShortcut(e);
    });
    if (window.CKEDITOR) {
        CKEDITOR.on('instanceReady', function (e) {
            e.editor.on('key', function (k) {
                if (k.data.keyCode === CKEDITOR.CTRL + 83) { k.cancel(); saveShortcut(k.data.domEvent && k.data.domEvent.$); }
            });
        });
    }

    form.find('[data-edit-count]').each(function () {
        var field = $(this), counter = $('<span class="ed-counter"></span>');
        field.closest('.form-group').children('label').append(counter);
        function update() { counter.text(field.val().length + ' ký tự'); }
        field.on('input', update);
        update();
    });

    form.find('[data-edit-show-password]').on('click', function () {
        var input = $($(this).data('edit-show-password')), hidden = input.attr('type') === 'password';
        input.attr('type', hidden ? 'text' : 'password');
        $(this).text(hidden ? 'Ẩn' : 'Hiện');
    });

    form.find('[data-edit-browse]').on('click', function () {
        var output = $($(this).data('edit-browse'));
        CKFinder.popup({
            chooseFiles: true, width: 800, height: 600,
            onInit: function (finder) {
                finder.on('files:choose', function (e) { output.val(e.data.files.first().getUrl()).trigger('change'); });
                finder.on('file:choose:resizedImage', function (e) { output.val(e.data.resizedUrl).trigger('change'); });
            }
        });
    });

    $('[data-edit-upload]').each(function () {
        var failed = 0, uploaded = 0;
        $(this).dropzone({
            url: $(this).data('edit-upload'),
            headers: { 'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content') },
            acceptedFiles: '.png,.jpg,.gif,.bmp,.jpeg',
            maxFilesize: 2,
            dictDefaultMessage: 'Kéo ảnh vào đây hoặc bấm để chọn (tối đa 2 MB mỗi ảnh)',
            dictFileTooBig: 'Ảnh {{filesize}} MB, vượt quá {{maxFilesize}} MB',
            dictInvalidFileType: 'Chỉ nhận file ảnh',
            success: function (file) { uploaded++; this.defaultOptions.success.call(this, file); },
            error: function (file, message) { failed++; this.defaultOptions.error.call(this, file, message); },
            queuecomplete: function () {
                // Reload to show the new photos, unless that would lose edits or hide an error.
                if (uploaded && !failed && !dirty) window.location = form.data('edit-form');
            }
        });
    });
})(jQuery);
