
<!DOCTYPE html>
<!--[if IE 9]>         <html class="no-js lt-ie10" lang="en"> <![endif]-->
<!--[if gt IE 9]><!--> <html class="no-js" lang="en"> <!--<![endif]-->
    <head>
       	<base href="<?=base_url()?>"/>
    	<meta charset="utf-8" />
		
        <title>Triều Tiến Administrator login</title>

        <meta name="description" content="Triều Tiến Administrator login">
        <meta name="author" content="Had Duy">
        <meta name="robots" content="noindex, nofollow">
        <meta name="viewport" content="width=device-width,initial-scale=1.0,user-scalable=0">
        
        <link rel="shortcut icon" href="favicon.ico" type="image/x-icon">
        <link rel="icon" href="favicon.ico" type="image/x-icon">
        <!-- END Icons -->

        <!-- Stylesheets -->
        <!-- Bootstrap is included in its original form, unaltered -->
        <link rel="stylesheet" href="css/bootstrap.min.css">

        <!-- Related styles of various icon packs and plugins -->
        <link rel="stylesheet" href="css/plugins.css">

        <!-- The main stylesheet of this template. All Bootstrap overwrites are defined in here -->
        <link rel="stylesheet" href="css/main.css">

        <!-- Include a specific file here from css/themes/ folder to alter the default theme of the template -->

        <!-- The themes stylesheet of this template (for using specific theme color in individual elements - must included last) -->
        <link rel="stylesheet" href="css/themes.css">
        <!-- END Stylesheets -->

    </head>
    <body>
       <div id="clouds">
			<div class="cloud x1"></div>
			<!-- Time for multiple clouds to dance around -->
			<div class="cloud x2"></div>
			<div class="cloud x4"></div>
			<div class="cloud x5"></div>
			<div class="cloud x3"></div>
			<div class="cloud x4"></div>
			<div class="cloud x5"></div>
		</div>
        <!-- Login Full Background -->
        <!-- For best results use an image with a resolution of 1280x1280 pixels (prefer a blurred image for smaller file size) -->
        <img src="img/placeholders/backgrounds/login_full_bg.jpg" alt="Login Full Background" class="full-bg animation-pulseSlow">
        <main id="login">
            <div class="login-head">
                <img src="img/logo.jpg" alt="Triều Tiến">
                <h1>Triều Tiến CMS<small>Đăng nhập để quản trị website</small></h1>
            </div>
            <form action="admin/manage/loginuser-module-user" method="post" id="form-login">
                <?php if (isset($viewData["Failed"])) { ?>
                    <p class="login-error" role="alert"><?php echo $viewData["Failed"]; ?></p>
                <?php } ?>
                <label for="username">Tên đăng nhập</label>
                <input type="text" id="username" name="username" autocomplete="username" autofocus>
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" autocomplete="current-password">
                <button type="submit">Đăng nhập</button>
            </form>
        </main>
        <style>
            body{ position:relative; overflow-x:hidden; min-height:100vh; margin:0; display:grid; place-items:center; padding:24px; background:#3b3b3b; color:#1f2733; font:15px/1.5 -apple-system,"Segoe UI",Roboto,Arial,sans-serif; }
            #login{ position:relative; z-index:1; width:100%; max-width:400px; background:#fff; border-radius:10px; overflow:hidden; }
            .login-head{ display:flex; align-items:center; gap:16px; padding:24px 28px; border-bottom:3px solid #c12f32; }
            .login-head img{ height:56px; border-radius:6px; }
            .login-head h1{ margin:0; font-size:20px; font-weight:600; }
            .login-head small{ display:block; margin-top:4px; color:#667085; font-size:14px; font-weight:400; }
            #form-login{ padding:24px 28px 28px; margin:0; }
            #form-login label{ display:block; margin:0 0 6px; font-weight:600; }
            #form-login input{ width:100%; height:44px; margin-bottom:18px; padding:0 12px; border:1px solid #cbd2dc; border-radius:6px; font-size:16px; }
            #form-login input:focus{ outline:0; border-color:#1f5fae; box-shadow:0 0 0 3px rgba(31,95,174,.18); }
            #form-login button{ width:100%; height:46px; border:0; border-radius:6px; background:#1f5fae; color:#fff; font-size:16px; font-weight:600; }
            #form-login button:hover{ background:#184b8a; }
            #form-login button:focus-visible{ outline:3px solid rgba(31,95,174,.4); outline-offset:2px; }
            .login-error{ padding:10px 14px; margin:0 0 18px; border-radius:6px; background:#fdf0f0; color:#8d1f22; }

            /* Original moving-cloud background, behind the form */
            #clouds{ position:fixed; top:0; left:0; right:0; bottom:0; overflow:hidden; }
            @media (prefers-reduced-motion: reduce){ .cloud{ animation:none !important; } }
			#clouds{
				padding: 100px 0;
			}

			/*Time to finalise the cloud shape*/
			.cloud {
				width: 200px; height: 60px;
				background: #858585;

				border-radius: 200px;
				-moz-border-radius: 200px;
				-webkit-border-radius: 200px;

				position: relative; 
			}

			.cloud:before, .cloud:after {
				content: '';
				position: absolute; 
				background: #858585;
				width: 100px; height: 80px;
				position: absolute; top: -15px; left: 10px;

				border-radius: 100px;
				-moz-border-radius: 100px;
				-webkit-border-radius: 100px;

				-webkit-transform: rotate(30deg);
				transform: rotate(30deg);
				-moz-transform: rotate(30deg);
			}

			.cloud:after {
				width: 120px; height: 120px;
				top: -55px; left: auto; right: 15px;
			}

			/*Time to animate*/
			.x1 {
				-webkit-animation: moveclouds 35s linear infinite;
				-moz-animation: moveclouds 35s linear infinite;
				-o-animation: moveclouds 35s linear infinite;
			}

			/*variable speed, opacity, and position of clouds for realistic effect*/
			.x2 {
				left: 200px;

				-webkit-transform: scale(0.6);
				-moz-transform: scale(0.6);
				transform: scale(0.6);
				opacity: 0.6; /*opacity proportional to the size*/

				/*Speed will also be proportional to the size and opacity*/
				/*More the speed. Less the time in 's' = seconds*/
				-webkit-animation: moveclouds 80s linear infinite;
				-moz-animation: moveclouds 80s linear infinite;
				-o-animation: moveclouds 80s linear infinite;
				
				-webkit-animation-delay: 2s;
				-moz-animation-delay: 2s;
				-o-animation-delay: 2s;
			}

			.x3 {
				left: -250px; top: -200px;

				-webkit-transform: scale(0.8);
				-moz-transform: scale(0.8);
				transform: scale(0.8);
				opacity: 0.8; /*opacity proportional to the size*/

				-webkit-animation: moveclouds 60s linear infinite;
				-moz-animation: moveclouds 60s linear infinite;
				-o-animation: moveclouds 60s linear infinite;
			}

			.x4 {
				left: 470px; top: -250px;

				-webkit-transform: scale(0.75);
				-moz-transform: scale(0.75);
				transform: scale(0.75);
				opacity: 0.75; /*opacity proportional to the size*/

				-webkit-animation: moveclouds 78s linear infinite;
				-moz-animation: moveclouds 78s linear infinite;
				-o-animation: moveclouds 78s linear infinite;
			}

			.x5 {
				left: -150px; top: -150px;

				-webkit-transform: scale(0.8);
				-moz-transform: scale(0.8);
				transform: scale(0.8);
				opacity: 0.8; /*opacity proportional to the size*/

				-webkit-animation: moveclouds 90s linear infinite;
				-moz-animation: moveclouds 90s linear infinite;
				-o-animation: moveclouds 90s linear infinite;
			}

			@-webkit-keyframes moveclouds {
				0% {margin-left: 1000px;}
				100% {margin-left: -1000px;}
			}
			@-moz-keyframes moveclouds {
				0% {margin-left: 1000px;}
				100% {margin-left: -1000px;}
			}
			@-o-keyframes moveclouds {
				0% {margin-left: 1000px;}
				100% {margin-left: -1000px;}
			}
        </style>

        <script src="js/jquery-1.10.2.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/plugins.js"></script>
        <script>
			
			function getPathFromUrl() {
			  return window.location.href.split(/[?#]/)[0];
			}
			window.history.pushState("", "Triều Tiến Administrator login", "admin/manage/login-module-user");
			

		</script>
		<?php  if($this->input->get("changepasswordsuccess") != ""){ ?>
		<script>
			$.bootstrapGrowl('<h4>SUCCESS!</h4> <p>Thao tác đổi mật khẩu thực hiện thành công</p>', {
				type: "success",
				delay: 1000,
				allow_dismiss: true,
				offset: { from: 'top', amount: 20 }, // 'top', or 'bottom'
				align: 'left', // ('left', 'right', or 'center')
			});
		</script>
		<?php } ?>
    </body>
</html>