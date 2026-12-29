// Sends the session's CSRF token with everything that changes data in the admin panel.
// The server side is Admin::require_csrf_token().
(function ($) {
    var token = $('meta[name="csrf-token"]').attr('content');

    function addToken(form) {
        if ((form.method || '').toLowerCase() !== 'post' || $(form).find('[name="csrf_token"]').length) return;
        $('<input type="hidden" name="csrf_token">').val(token).appendTo(form);
    }

    $(function () { $('form').each(function () { addToken(this); }); });
    // Forms that were loaded into the page later.
    document.addEventListener('submit', function (e) { addToken(e.target); }, true);

    $.ajaxPrefilter(function (options, original, xhr) {
        if (!options.crossDomain) xhr.setRequestHeader('X-CSRF-Token', token);
    });
    $(document).ajaxError(function (e, xhr) {
        if (xhr.status === 403) alert((xhr.responseJSON && xhr.responseJSON.msg) || 'Yêu cầu bị từ chối. Vui lòng tải lại trang.');
    });

    // Delete and mark links change data, so they are sent as a POST. An onclick confirm() that was refused stops here.
    $(document).on('click', 'a[href*="admin/manage/delete"], a[href*="admin/manage/mark"]', function (e) {
        if (e.isDefaultPrevented()) return;
        e.preventDefault();
        var form = $('<form method="post" hidden></form>').attr('action', $(this).attr('href')).appendTo('body');
        addToken(form[0]);
        form[0].submit();
    });
})(jQuery);
