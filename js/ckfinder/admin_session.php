<?php

/**
 * CKFinder runs outside CodeIgniter, so this reads the admin panel's session file
 * to see whether the visitor is a logged-in admin. Anything unclear means "no".
 */
function ckfinder_is_admin()
{
    $root = dirname(dirname(__DIR__));
    defined('BASEPATH') || define('BASEPATH', $root . '/system/'); // the config files exit without it

    // The same settings CodeIgniter uses, including the per-environment file.
    $settings = function () use ($root) {
        $config = array();
        include $root . '/application/config/config.php';
        $environment = isset($_SERVER['CI_ENV']) ? basename($_SERVER['CI_ENV']) : 'development'; // same default as index.php
        $override = $root . '/application/config/' . $environment . '/config.php';
        if (is_file($override)) {
            include $override;
        }
        return $config;
    };
    $config = $settings();

    if ($config['sess_driver'] !== 'files' || empty($config['sess_save_path'])) {
        return false;
    }

    $name = $config['sess_cookie_name'];
    $id = isset($_COOKIE[$name]) ? $_COOKIE[$name] : '';
    if (!is_string($id) || !preg_match('/^[0-9a-zA-Z,-]{20,256}$/D', $id)) {
        return false;
    }

    $file = rtrim($config['sess_save_path'], '/\\') . '/' . $name
        . ($config['sess_match_ip'] ? md5($_SERVER['REMOTE_ADDR']) : '') . $id;
    if (!is_file($file) || filemtime($file) < time() - $config['sess_expiration']) {
        return false;
    }

    $session = ckfinder_decode_session((string) file_get_contents($file));
    return !empty($session['username']) && isset($session['isadmin']) && $session['isadmin'] === true;
}

/** Decodes PHP's "name|serialized value" session format without starting a session. */
function ckfinder_decode_session($data)
{
    $session = array();
    while (($bar = strpos($data, '|')) !== false) {
        $name = substr($data, 0, $bar);
        $data = substr($data, $bar + 1);
        $value = @unserialize($data, array('allowed_classes' => false));
        if ($value === false && strncmp($data, 'b:0;', 4) !== 0) {
            return array();
        }
        $session[$name] = $value;
        $data = (string) substr($data, strlen(serialize($value)));
    }
    return $session;
}
