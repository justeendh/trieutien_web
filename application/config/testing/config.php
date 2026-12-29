<?php
defined('BASEPATH') OR exit('No direct script access allowed');

// Docker overrides, merged over application/config/config.php when CI_ENV=testing.
$config['sess_save_path'] = sys_get_temp_dir();
$config['log_threshold'] = 1;
