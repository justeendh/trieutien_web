<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Admin extends CI_Controller {
 

	public function __construct() {
		parent::__construct();
		$this->load->library('session');
		$this->load->helper('cookie');
		$this->load->helper(array('form', 'url', 'counter'));
		$this->load->database();
		$this->load->library('user_agent');
		$this->load->library('form_validation');
		
		if(($this->router->fetch_method() != "login" && $this->router->fetch_method() != "loginuser")) {
			if($this->session->username == "" ) redirect('admin/manage/login-module-user', 'location');
			$this->require_csrf_token();
		} 

		if($this->input->cookie('admin-language') == null || $this->input->cookie('admin-language') == ''){			
			$cookie = array(
				'name'   => 'admin-language',
				'value'  => 'Vi-VN',                            
				'expire' => 86400*30,                                                                                   
				'secure' => FALSE
			);
			$this->input->set_cookie($cookie);
			$_COOKIE['admin-language'] = 'Vi-VN'; // the cookie only arrives with the next request
		} 
		set_error_handler(array($this,'myCustomErrorHandler'));
	}

	// Every action needs a POST with the session's token, except those that only show something.
	// A new action is therefore protected unless it is added to this list.
	private function require_csrf_token()
	{
		if(!is_string($this->session->csrf_token)) $this->session->set_userdata('csrf_token', bin2hex($this->security->get_random_bytes(32)));
		
		$readOnly = array('index', 'logout', 'changelang', 'getlogsupdated', 'listuser', 'adduser', 'modifyuser', 'infomations',
			'customcontact', 'elements', 'addarticle', 'modifyarticle', 'addproject', 'modifyproject', 'addimage', 'modifyimage',
			'listgroups', 'creategroup');
		if(in_array(strtolower($this->router->fetch_method()), $readOnly, TRUE)) return;
		
		$token = $this->input->post('csrf_token');
		if($token === NULL) $token = $this->input->get_request_header('X-CSRF-Token');
		unset($_POST['csrf_token']); // saveinfomations() treats every posted field as a setting
		if($this->input->method() === 'post' && is_string($token) && $token !== '' && hash_equals($this->session->csrf_token, $token)) return;
		
		$message = 'Yêu cầu không hợp lệ hoặc phiên làm việc đã đổi. Vui lòng quay lại, tải lại trang rồi thử lại.';
		if(!$this->input->is_ajax_request()) show_error($message, 403, 'Không thực hiện được');
		set_status_header(403);
		header('Content-Type: application/json');
		exit(json_encode(array('success' => false, 'msg' => $message, 'error' => $message)));
	}

	public function myCustomErrorHandler($errno, $errstr, $errfile, $errline) {
		echo "";
	}
	
	public function closeConnection(){
		unset(
			$_SESSION['username'],
			$_SESSION['fullname'],
			$_SESSION['isadmin']
		);
	}
		
	public function getlogsupdated(){
		$counterdate = $this->db->query("SELECT COUNTER FROM hd_userbydatelogs WHERE DATE_ACCESS = ?", array(date('Y-m-d')));
		$counterdateval = 0;
		if($counterdate->num_rows() == 0 ){
			$counterdateval = 0;
			$qr = "INSERT INTO hd_userbydatelogs (DATE_ACCESS, COUNTER) VALUES ('".date('Y-m-d')."', 0);";
			$query =$this->db->query($qr);
		}
		else $counterdateval = $counterdate->row()->COUNTER;
		$data = array("countvisitor" => count_visitor(), "counterdate" =>  array("date" => date('Y-m-d'), "counter" => $counterdateval )); 
		echo json_encode($data);
	}
//	
//	
//	public function insertdata(){
//		// Set timezone
//		date_default_timezone_set('UTC');
//		// Start date
//		$date = '2018-07-31';
//		// End date
//		$end_date = '2018-09-21';
//		while (strtotime($date) <= strtotime($end_date)) {
//			$qr = "INSERT INTO hd_userbydatelogs (DATE_ACCESS, COUNTER) VALUES ('".$date."', 0)";
//			$query =$this->db->query($qr);
//			echo $qr."\r\n";
//			$date = date ("Y-m-d", strtotime("+1 day", strtotime($date)));
//		}
//	}
	
	
	public function login(){		
		$this->load->view('admin/login');
	}

	public function changelang($language){	
		$cookie = array(
			'name'   => 'admin-language',
			'value'  => $language,                            
			'expire' => 86400*30,                                                                                   
			'secure' => FALSE
		);
		$this->input->set_cookie($cookie);
		redirect('admin', 'location');
	}
	
	public function loginuser(){	
		$username = $this->input->post("username");
		$password = $this->input->post("password");
		if($username == "" || $password == ""){
			$data["viewData"] = array("Failed" => "Vui lòng nhập tài khoản và mật khẩu");
			$this->load->view('admin/login', $data);
			return;
		}
		$this->load->model('User', 'userModel');
		$user = $this->userModel->find_by_login($username, $password);
		if($user !== NULL){			
			$userlogin = array(
				'username'  => $user->USERNAME,
				'fullname'     => $user->FULL_NAME,
				'isadmin' => $user->IS_ADMIN == 1 ? true : false
			);
			$this->session->set_userdata($userlogin);
			redirect('admin', 'location');
		}
		else{
			$data["viewData"] = array("Failed" => "Tài khoản hoặc mật khẩu không đúng");
			$this->load->view('admin/login', $data);
			return;
		}
				//echo $this->session->username;
	}
	
	public function logout(){		
		unset(
			$_SESSION['username'],
			$_SESSION['fullname'],
			$_SESSION['isadmin']
		);
		redirect('admin/manage/login-module-user', 'location');
	}
	
	public function changepassworduser(){
		$NEW_PASSWORD_CURRENT_USER = $this->input->post("NEW_PASSWORD_CURRENT_USER");
		if (isset($NEW_PASSWORD_CURRENT_USER) && $NEW_PASSWORD_CURRENT_USER != "")
		{
			$this->db->query("UPDATE hd_users SET PASSWORD = ? WHERE USERNAME = ?", array(password_hash($NEW_PASSWORD_CURRENT_USER, PASSWORD_DEFAULT), $this->session->username));
			if($this->db->affected_rows() > 0) redirect('admin/manage/login-module-user?changepasswordsuccess=true', 'location');
			else redirect('admin?changepasswordfailed=true', 'location');
		}
		else{
			redirect('admin?changepasswordfailed=true', 'location');
		}
	}
	
	// The on/off switches in the lists send "true" or "false".
	private function posted_flag($name)
	{
		return filter_var($this->input->post($name), FILTER_VALIDATE_BOOLEAN) ? 1 : 0;
	}
	
	// Back to the edit form for "save and keep editing", otherwise to the list.
	private function redirect_after_save($editUrl, $listUrl)
	{
		$this->session->set_flashdata('admin_success', 'Đã lưu thay đổi.');
		redirect($this->input->post('SAVE_AND_STAY') ? $editUrl : $listUrl, 'location');
	}
	
	public function index()
	{
		$data = array('content'=>'admin/home');
		$this->load->view('admin/master_view', $data);
	}
	
	public function toogleenablesite(){
		$visible = $this->posted_flag("visible");
		$this->db->query("UPDATE hd_infomations SET VAL_INFO = ? WHERE KEY_INFO = 'stopwebsite'", array($visible));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	public function listuser(){

		$langQuery = get_cookie("admin-language");

		$this->load->library('pagination');
		$limitrec = 20;
		$per_page = $this->input->get("per_page");
		$per_page = max(1, (int) $per_page);
		$offsetSelect = ($per_page-1)*$limitrec;
		$searchq = $this->input->get("searchq");
		$filterQr = "";
		$params = array();
		if((string) $searchq !== ""){
			$filterQr = " WHERE USERNAME LIKE ? OR FULL_NAME LIKE ?";
			$params = array('%'.$searchq.'%', '%'.$searchq.'%');
		}
		
		$data = array('content'=>'admin/listuser');
		$contentModel = $this->db->query("SELECT * FROM hd_users".$filterQr." LIMIT ?, ?", array_merge($params, array($offsetSelect, $limitrec)));
		$queryCount = $this->db->query("SELECT count(*) TOTAL_REC FROM hd_users".$filterQr, $params);		
		$data['viewData'] = array('TOTAL_REC' => $queryCount->row()->TOTAL_REC);
		$data["contentModel"] = $contentModel->result();
		$this->load->view('admin/master_view', $data);
	} 
	
	public function adduser($module)
	{	
		$this->load->model('User', 'contentModel');
		$this->contentModel->IS_ADMIN = false;
		
		$data = array();
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "false");
		$data['content'] = 'admin/edituser';
		$this->load->view('admin/master_view', $data);
	}
	
	public function modifyuser($module)
	{	
		$id = $_GET['id'];
		$this->load->model('User', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$queryGetArticleItem = $this->db->query("SELECT * FROM hd_users WHERE USERNAME = ? LIMIT 1", array($id));
		$this->contentModel->loadfromquery($queryGetArticleItem->row());
			
		$data = array();
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "true");
		$data['content'] = 'admin/edituser';
		$this->load->view('admin/master_view', $data);
	}
	
	public function saveuser($module){		
		$ACTION_EDIT = $this->input->post('ACTION_EDIT');	
		
		if($ACTION_EDIT == "false"){
			$config = array(
				array(
					'field' => 'FULL_NAME',
					'label' => 'Tên người dùng',
					'rules' => 'required',
					'errors' => array(
						'required' => 'Vui lòng nhập %s.',
					)
				),
				array(
					'field' => 'USERNAME',
					'label' => 'Tên đăng nhập',
					'rules' => 'required',
					'errors' => array(
						'required' => 'Vui lòng nhập %s.',
					)
				),
				array(
					'field' => 'NEW_PASSWORD',
					'label' => 'Mật khẩu đăng nhập',
					'rules' => 'required',
					'errors' => array(
						'required' => 'Vui lòng nhập %s.',
					)
				)
			);
		}
		else{
			$config = array(
				array(
					'field' => 'FULL_NAME',
					'label' => 'Tên người dùng',
					'rules' => 'required',
					'errors' => array(
						'required' => 'Vui lòng nhập %s.',
					)
				)
			);
		}

		$this->form_validation->set_rules($config);
		
		$this->load->model('User', 'contentModel');
		$this->contentModel->loadinput_entry();
		if ($this->form_validation->run() == FALSE)
		{
			$data = array();
			$data['contentModel'] = $this->contentModel;
			$data['viewData'] = array('ACTION_EDIT' => $ACTION_EDIT);
			$data['content'] = 'admin/edituser';
			$this->load->view('admin/master_view', $data);
		}
		else
		{
					

			if($ACTION_EDIT == "false"){	
				$this->contentModel->insert_entry();
			}
			else{
				$this->contentModel->update_entry();
			}
			$this->redirect_after_save('admin/manage/modifyuser-module-user?id='.urlencode($this->input->post('USERNAME')), 'admin/manage/listuser-module-user');
		}
	}
	
	
	public function deleteuser($module){
		$id = $_GET['id'];		
		$this->db->where('USERNAME', $id);
		$this->db->where("IS_ADMIN !=", 1);
		$this->db->delete('hd_users');
		redirect('admin/manage/listuser-module-user', 'location');
	}
	
	//=============================
	
	
	public function infomations()
	{
		$langQuery = get_cookie("admin-language");

		$data = array('content'=>'admin/infomations');
		$contentModel = $this->db->query("SELECT * FROM hd_infomations a WHERE  a.LANGUAGE = ? OR a.LANGUAGE = 'ALL'  ORDER BY SORT_INDEX", array($langQuery));
		$data['langQuery'] = $langQuery;
		$data["contentModel"] = $contentModel->result();
		$this->load->view('admin/master_view', $data);
	}
	
	public function saveinfomations(){
		$langQuery = get_cookie("admin-language");
		
		$this->db->trans_start();
		foreach($this->input->post() as $key => $val)  
		{
			// Rows marked ALL are shared by every language.
			$this->db->where('KEY_INFO', $key);
			$this->db->where_in('LANGUAGE', array($langQuery, 'ALL'));
			$this->db->where('VISIBLE_EDIT', 1);
			$this->db->update('hd_infomations', array('VAL_INFO' => $val));
		}  
		$this->db->trans_complete();
		
		if ($this->db->trans_status() === FALSE) $this->session->set_flashdata('admin_error', "Lưu các thông tin không thành công !");
		else $this->session->set_flashdata('admin_success', "Lưu các thông tin thành công !");
		redirect('admin/manage/infomations-module-info', 'location');
	}
	
	public function customcontact()
	{
		$data = array('content'=>'admin/customcontact');
		$this->load->library('pagination');
		$limitrec = 20;
		$per_page = $this->input->get("per_page");
		$per_page = max(1, (int) $per_page);
		
		$condition = " WHERE 1 = 1 ";
		$viewtype = $this->input->get("viewtype");
		$datecreatedfrom = $this->input->get("datecreatedfrom");
		$datecreatedto = $this->input->get("datecreatedto");
		if(!isset($datecreatedto) || $datecreatedto == null) $datecreatedto = $datecreatedfrom;
		$params = array();
		if((string) $viewtype !== "" && $viewtype != "all"){
			$condition .= " AND STATUS_CONTACT = ?";
			$params[] = (int) $viewtype;
		}
		if((string) $datecreatedfrom !== ""){
			$condition .= " AND DATE_CREATED >= ? AND DATE_CREATED <= ?";
			$params[] = date('Y-m-d', strtotime($datecreatedfrom))." 00:00:00";
			$params[] = date('Y-m-d', strtotime($datecreatedto))." 23:59:59";
		}
		
		$searchq = $this->input->get("searchq");
		if((string) $searchq !== ""){
			$condition .= " AND (NAME_CONTACT LIKE ? OR EMAIL_CONTACT LIKE ? OR PHONE_CONTACT LIKE ? OR TITLE_CONTACT LIKE ? OR CONTENT_CONTACT LIKE ?)";
			$params = array_merge($params, array_fill(0, 5, '%'.$searchq.'%'));
		}
		
		$offsetSelect = ($per_page-1)*$limitrec;
		$queryCount = $this->db->query("SELECT count(*) TOTAL_REC FROM hd_contacts ".$condition, $params);	
		$queryListContact = $this->db->query("SELECT * FROM hd_contacts ".$condition." ORDER BY STATUS_CONTACT, DATE_CREATED DESC
				LIMIT ?, ?", array_merge($params, array($offsetSelect, $limitrec)));

		$data['viewData'] = array('TOTAL_REC' => $queryCount->row()->TOTAL_REC);
		$data["contentModel"] = $queryListContact->result();
	 	$this->load->view('admin/master_view', $data);
	}
	
	public function markviewcontact(){
		$id = $this->input->get("id");
		$query = $this->db->query("UPDATE hd_contacts SET STATUS_CONTACT = 1 WHERE ID = ?", array((int) $id));	
		
		$paramsQrs   = $_SERVER['QUERY_STRING'];
		parse_str($paramsQrs, $get_array);
		unset($get_array["id"]);
		$newParamQrs = http_build_query($get_array);
		redirect('admin/manage/customcontact-module-contact?'.$newParamQrs, 'location');
	}
	
	public function markunviewcontact(){
		$id = $this->input->get("id");
		$query = $this->db->query("UPDATE hd_contacts SET STATUS_CONTACT = 0 WHERE ID = ?", array((int) $id));	
		
		$paramsQrs   = $_SERVER['QUERY_STRING'];
		parse_str($paramsQrs, $get_array);
		unset($get_array["id"]);
		$newParamQrs = http_build_query($get_array);
		redirect('admin/manage/customcontact-module-contact?'.$newParamQrs, 'location');
	}
	
	public function markreplycontact(){
		$id = $this->input->get("id");
		$query = $this->db->query("UPDATE hd_contacts SET STATUS_CONTACT = 2 WHERE ID = ?", array((int) $id));	
		
		$paramsQrs   = $_SERVER['QUERY_STRING'];
		parse_str($paramsQrs, $get_array);
		unset($get_array["id"]);
		$newParamQrs = http_build_query($get_array);
		redirect('admin/manage/customcontact-module-contact?'.$newParamQrs, 'location');
	}
	
	//=============================
	
	public function elements($module)
	{		
		$langQuery = get_cookie("admin-language");
		
		$this->load->library('pagination');
		$limitrec = 20;
		$searchq = $this->input->get("searchq");
		$groupId = $this->input->get("groupId");
		$per_page = $this->input->get("per_page");
		$per_page = max(1, (int) $per_page);
		$offsetSelect = ($per_page-1)*$limitrec;
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$filterQr = " WHERE a.ID_MODULE = ? AND a.LANGUAGE = ?";
		$params = array($module, $langQuery);
		$nameColumns = array("0" => "NAME_AR", "1" => "NAME_AR", "2" => "NAME_PRJ", "3" => "NAME_IMG", "4" => "NAME_IMG");
		$type = $queryModule->row()->TYPE_MD;
		if((string) $searchq !== "" && isset($nameColumns[$type])){
			$filterQr .= " AND a.".$nameColumns[$type]." LIKE ?";
			$params[] = '%'.$searchq.'%';
		}
		if((string) $groupId !== ""){
			$filterQr .= " AND a.GROUP_ID = ?";
			$params[] = (int) $groupId;
		}
		$pageParams = array_merge($params, array($offsetSelect, $limitrec));
		switch($type){
			case "1":
			case "0":
				$data['content'] = 'admin/elementarticles';
				$queryCount = $this->db->query("SELECT count(*) TOTAL_REC FROM hd_articles a".$filterQr, $params);		
				$data['viewData'] = array('TOTAL_REC' => $queryCount->row()->TOTAL_REC);
				$queryArticle = $this->db->query("SELECT a.*, g.NAME_GR FROM hd_articles a left join hd_groups g on a.GROUP_ID = g.ID_GR".$filterQr." ORDER BY SORT_INDEX, DATE_MODIFIED DESC, DATE_CREATED DESC LIMIT ?, ?", $pageParams);
				
				$data['contentModel'] = $queryArticle->result();
				break;
			case "2":				
				$data['content'] = 'admin/elementprojects';
				$queryCount = $this->db->query("SELECT count(*) TOTAL_REC FROM hd_projects a".$filterQr, $params);		
				$data['viewData'] = array('TOTAL_REC' => $queryCount->row()->TOTAL_REC);
				$query = $this->db->query("SELECT a.*, g.NAME_GR FROM hd_projects a left join hd_groups g on a.GROUP_ID = g.ID_GR".$filterQr." ORDER BY DATE_MODIFIED DESC, DATE_CREATED DESC LIMIT ?, ?", $pageParams);
				$data['contentModel'] = $query->result();
				break;
			case "3":
			case "4":
				$data['content'] = 'admin/elementimages';
				$queryCount = $this->db->query("SELECT count(*) TOTAL_REC FROM hd_images a".$filterQr, $params);		
				$data['viewData'] = array('TOTAL_REC' => $queryCount->row()->TOTAL_REC);
				$query = $this->db->query("SELECT a.*, g.NAME_GR FROM hd_images a left join hd_groups g on a.GROUP_ID = g.ID_GR".$filterQr." ORDER BY SORT_INDEX LIMIT ?, ?", $pageParams);
				$data['contentModel'] = $query->result();
				break;
			case "5":
				$this->load->helper(array('form', 'url'));
				$data['content'] = 'admin/elementRedirectlink';
				break;
			default:
				break;
		}
		$this->load->view('admin/master_view', $data);
	}
	
	public function addarticle($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$this->load->model('Article', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$this->contentModel->VISIBLE_AR = true;
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "false");
		$data['content'] = 'admin/editarticle';
		$this->load->view('admin/master_view', $data);
	}
	
	public function modifyarticle($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$arid = $_GET['arid'];
		$this->load->model('Article', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$queryGetArticleItem = $this->db->query("SELECT * FROM hd_articles WHERE ID_AR = ? LIMIT 1", array((int) $arid));
		$this->contentModel->loadfromquery($queryGetArticleItem->row());
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "true");
		$data['content'] = 'admin/editarticle';
		$this->load->view('admin/master_view', $data);
	}
	
	public function savearticle($module){		
		$langQuery = get_cookie("admin-language");
			
		$NEW_AFTER_SAVE_ARTICLE = $this->input->post('NEW_AFTER_SAVE_ARTICLE');
		$IMAGE_ARTICLE_UPLOAD = $this->input->post('IMAGE_ARTICLE_UPLOAD');
		$page = $this->input->post('page');		
		$ACTION_EDIT = $this->input->post('ACTION_EDIT');
		$oldImagePath = "";
		if($ACTION_EDIT == "true") $oldImagePath = $this->input->post('IMAGE_AR');		
		$ImageFileName = "";
		
		
		$config = array(
			array(
				'field' => 'NAME_AR',
				'label' => 'Tên bài viết',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			)
		);

		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));	
		$this->form_validation->set_rules($config);
		
		$this->load->model('Article', 'contentModel');
		$this->contentModel->loadinput_entry();
		if ($this->form_validation->run() == FALSE)
		{
			$this->contentModel->IMAGE_AR = $IMAGE_ARTICLE_UPLOAD;
			$data = array();
			$data['langQuery'] = $langQuery;
			$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
			$data['moduleName'] = $queryModule->row()->NAME_MD;
			$data['moduleID'] = $queryModule->row()->ID_MODULE;
			$data['moduleType'] = $queryModule->row()->TYPE_MD;
			$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
			$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
			$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
			$data['contentModel'] = $this->contentModel;
			$data['viewData'] = array('ACTION_EDIT' => $ACTION_EDIT);
			$data['content'] = 'admin/editarticle';
			$this->load->view('admin/master_view', $data);
		}
		else
		{
			if (isset($IMAGE_ARTICLE_UPLOAD) && $IMAGE_ARTICLE_UPLOAD != "" && (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false 
					|| strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/jpeg;base64') !== false || strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false))
			{
				$fileType = ".jpg";
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false) {
					$fileType = ".png";
				}
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false) {
					$fileType = ".gif";
				}
				$ImageFileName = friendlyName($this->contentModel->NAME_AR).date('YmdHis').$fileType;
				$success = saveBase64Png($ImageFileName, $IMAGE_ARTICLE_UPLOAD);
				if($success){
					$this->contentModel->IMAGE_AR = "imagesUpload/".$ImageFileName;
					try {
						if (file_exists($oldImagePath)) unlink($oldImagePath);
					} 
					catch (Exception $e) {}
				}
			}
			else{
				$this->contentModel->IMAGE_AR = $oldImagePath;
			}
			

			if($ACTION_EDIT == "false"){				
				if($queryModule->row()->TYPE_MD == 0){
					$querySortIndex = $this->db->query("SELECT MAX(SORT_INDEX) MAX_SORT_INDEX FROM hd_articles a WHERE ID_MODULE = ? AND a.LANGUAGE = ?", array($module, $langQuery));
					if($querySortIndex->row()->MAX_SORT_INDEX == null) $this->contentModel->SORT_INDEX = 0;
					$this->contentModel->SORT_INDEX = ((int)$querySortIndex->row()->MAX_SORT_INDEX)+1;
				}
				$this->contentModel->USER_CREATED = $this->session->fullname.'('.$this->session->username.')';
				$this->contentModel->LANGUAGE = $langQuery;
				$this->contentModel->insert_entry();
				$savedId = $this->db->insert_id();
			}
			else{
				$this->contentModel->USER_MODIFIED = $this->session->fullname.'('.$this->session->username.')';
				$this->contentModel->LANGUAGE = $langQuery;
				$this->contentModel->update_entry();
				$savedId = (int)$this->input->post('ID_AR');
			}
			$this->redirect_after_save('admin/manage/modifyarticle-module-'.$module.'?arid='.$savedId, 'admin/manage/elements-module-'.$module);
		}
	}
	
	
	public function deletearticle($module){
		$arid = $_GET['arid'];		
		$fileDetete = $this->db->query("SELECT IMAGE_AR FROM hd_articles WHERE ID_AR = ?", array((int) $arid));
		$this->db->where('ID_AR', $arid);
		$this->db->delete('hd_articles');
		if($this->db->affected_rows() > 0) {
			try {
				if (file_exists($fileDetete->row()->IMAGE_AR)) unlink($fileDetete->row()->IMAGE_AR);
			} 
			catch (Exception $e) {}
		}
		redirect('admin/manage/elements-module-'.$module, 'location');
	}
	
	public function tooglevisiblearticle(){
		$arid = $this->input->post("arid");
		$visible = $this->posted_flag("visible");
		$this->db->query("UPDATE hd_articles SET VISIBLE_AR = ? WHERE ID_AR = ?", array($visible, (int) $arid));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	public function tooglepriorityarticle(){
		$arid = $this->input->post("arid");
		$priority = $this->input->post("priority");
		$this->db->query("UPDATE hd_articles SET PRIORITY = ? WHERE ID_AR = ?", array((int) $priority, (int) $arid));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	public function sortarticle($module){
		$langQuery = get_cookie("admin-language");
		
		$currentpage = $this->input->post("currentpage");
		$items = $this->input->post("items");
		$this->db->trans_start();
		for ($i = 0; $i < count($items); $i++) {			
			if($items[$i] == "") continue;
			$this->db->query("UPDATE hd_articles SET SORT_INDEX = ? WHERE ID_AR = ?", array((int) (($currentpage-1)*20+$i), (int) $items[$i]));
		}
		$this->db->trans_complete();
		if ($this->db->trans_status() === FALSE)
		{
			$arr['success'] = false;
		} else $arr['success'] = true;
		
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	//=====================================
	
	public function addproject($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$this->load->model('Project', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$this->contentModel->VISIBLE_PRJ = true;
		$this->contentModel->GROUP_ID = $this->session->lastprojectcat;
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "false");
		$data['content'] = 'admin/editproject';
		$this->load->view('admin/master_view', $data);
	}
	
	public function modifyproject($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$id = $_GET['id'];
		$this->load->model('Project', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$queryGetArticleItem = $this->db->query("SELECT * FROM hd_projects WHERE ID_PRJ = ? LIMIT 1", array((int) $id));
		$this->contentModel->loadfromquery($queryGetArticleItem->row());
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "true");
		$data['content'] = 'admin/editproject';
		$this->load->view('admin/master_view', $data);
	}
	
	public function tooglevisibleproject(){
		$id = $this->input->post("id");
		$visible = $this->posted_flag("visible");
		$this->db->query("UPDATE hd_projects SET VISIBLE_PRJ = ? WHERE ID_PRJ = ?", array($visible, (int) $id));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	
	public function tooglepriorityproject(){
		$arid = $this->input->post("arid");
		$priority = $this->input->post("priority");
		$this->db->query("UPDATE hd_projects SET PRIORITY = ? WHERE ID_PRJ = ?", array((int) $priority, (int) $arid));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	
	public function saveproject($module){		
		$langQuery = get_cookie("admin-language");
			
		$NEW_AFTER_SAVE_ARTICLE = $this->input->post('NEW_AFTER_SAVE_ARTICLE');
		$IMAGE_ARTICLE_UPLOAD = $this->input->post('IMAGE_ARTICLE_UPLOAD');
		$page = $this->input->post('page');		
		$ACTION_EDIT = $this->input->post('ACTION_EDIT');
		$oldImagePath = "";
		if($ACTION_EDIT == "true") $oldImagePath = $this->input->post('IMAGE_PRJ');		
		$ImageFileName = "";
		
		
		$config = array(
			array(
				'field' => 'NAME_PRJ',
				'label' => 'Tên sản phẩm/dự án',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			),
			array(
				'field' => 'HOST_PRJ',
				'label' => 'Chủ đầu tư',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			),
			array(
				'field' => 'LOCATION_PRJ',
				'label' => 'Địa điểm thi công',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			),
			array(
				'field' => 'YEAR_PRJ',
				'label' => 'Ngày khởi công',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			)
		);

		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));	
		$this->form_validation->set_rules($config);
		
		$this->load->model('Project', 'contentModel');
		$this->contentModel->loadinput_entry();
		if ($this->form_validation->run() == FALSE)
		{
			$this->contentModel->IMAGE_PRJ = $IMAGE_ARTICLE_UPLOAD;
			$data = array();
			$data['langQuery'] = $langQuery;
			$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
			$data['moduleName'] = $queryModule->row()->NAME_MD;
			$data['moduleID'] = $queryModule->row()->ID_MODULE;
			$data['moduleType'] = $queryModule->row()->TYPE_MD;
			$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
			$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
			$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
			$data['contentModel'] = $this->contentModel;
			$data['viewData'] = array('ACTION_EDIT' => $ACTION_EDIT);
			$data['content'] = 'admin/editproject';
			$this->load->view('admin/master_view', $data);
		}
		else
		{
			if (isset($IMAGE_ARTICLE_UPLOAD) && $IMAGE_ARTICLE_UPLOAD != "" && (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false 
					|| strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/jpeg;base64') !== false || strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false))
			{
				$fileType = ".jpg";
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false) {
					$fileType = ".png";
				}
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false) {
					$fileType = ".gif";
				}
				$ImageFileName = friendlyName($this->contentModel->NAME_PRJ).date('YmdHis').$fileType;
				$success = saveBase64Png($ImageFileName, $IMAGE_ARTICLE_UPLOAD, "ProjectsPhotos");
				if($success){
					$this->contentModel->IMAGE_PRJ = "imagesUpload/ProjectsPhotos/".$ImageFileName;
					try {						 
						if (file_exists($oldImagePath)) unlink($oldImagePath);
					} 
					catch (Exception $e) {}
				}
			}
			else{
				$this->contentModel->IMAGE_PRJ = $oldImagePath;
			}
			
			$this->session->set_userdata(array("lastprojectcat" => $this->input->post("GROUP_ID")));
			
			if($ACTION_EDIT == "false"){				
				
				$this->contentModel->USER_CREATED = $this->session->fullname.'('.$this->session->username.')';
				$this->contentModel->LANGUAGE = $langQuery;
				$this->contentModel->insert_entry();
				
				$insert_id = $this->db->insert_id();	
				$editUrl = 'admin/manage/modifyproject-module-'.$module."?id=".$insert_id;
				$this->redirect_after_save($editUrl, $editUrl);
			}
			else{
				$this->contentModel->USER_MODIFIED = $this->session->fullname.'('.$this->session->username.')';
				$this->contentModel->LANGUAGE = $langQuery;
				$this->contentModel->update_entry();
				$this->redirect_after_save('admin/manage/modifyproject-module-'.$module.'?id='.(int)$this->input->post('ID_PRJ'), 'admin/manage/elements-module-'.$module);
			}
		}
	}
	
	
	public function deleteproject($module){
		$id = $_GET['id'];		
		$fileDetete = $this->db->query("SELECT IMAGE_PRJ FROM hd_projects WHERE ID_PRJ = ?", array((int) $id));
		$fileImageListDetete = $this->db->query("SELECT ID, IMAGE_URL FROM hd_images WHERE ID_MODULE = ? AND REF_ID = ?", array($module."_ref_".$id, (int) $id));
		
		$this->db->trans_start();
		$this->db->where('ID_PRJ', $id);
		$this->db->delete('hd_projects');
		$fileDelOnDisk = array();
		foreach($fileImageListDetete->result() as $imagedetailDel){
			$this->db->where('ID', $imagedetailDel->ID);
			$this->db->delete('hd_images');
			array_push($fileDelOnDisk, $imagedetailDel->IMAGE_URL);
		}
		
		$this->db->trans_complete();
		
		if ($this->db->trans_status() === TRUE){
			try { if (file_exists($fileDetete->row()->IMAGE_PRJ)) unlink($fileDetete->row()->IMAGE_PRJ); } catch (Exception $e) {}
			foreach($fileDelOnDisk as $imagedetailDelonDisk){
				try { if (file_exists($imagedetailDelonDisk)) unlink($imagedetailDelonDisk); } catch (Exception $e) {}
			}
		}
		redirect('admin/manage/elements-module-'.$module, 'location');
	}
	
	
	//==============================
	
	public function addimage($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$this->load->model('Image', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$this->contentModel->VISIBLE_IMG = true;
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "false");
		$data['content'] = 'admin/editimage';
		$this->load->view('admin/master_view', $data);
	}
	
	public function modifyimage($module)
	{	
		$langQuery = get_cookie("admin-language");
		
		$id = $_GET['id'];
		$this->load->model('Image', 'contentModel');
		$this->contentModel->ID_MODULE = $module;
		$queryGetArticleItem = $this->db->query("SELECT * FROM hd_images WHERE ID = ? LIMIT 1", array((int) $id));
		$this->contentModel->loadfromquery($queryGetArticleItem->row());
		
		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));		
		$data = array();
		$data['langQuery'] = $langQuery;
		$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
		$data['moduleName'] = $queryModule->row()->NAME_MD;
		$data['moduleID'] = $queryModule->row()->ID_MODULE;
		$data['moduleType'] = $queryModule->row()->TYPE_MD;
		$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
		$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
		$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
		$data['contentModel'] = $this->contentModel;
		$data['viewData'] = array('ACTION_EDIT' => "true");
		$data['content'] = 'admin/editimage';
		$this->load->view('admin/master_view', $data);
	}
	
	public function deleteimage($module){
		$id = $_GET['id'];
		$fileDetete = $this->db->query("SELECT IMAGE_URL FROM hd_images WHERE ID = ?", array((int) $id));
		$fileImageListDetete = $this->db->query("SELECT ID, IMAGE_URL FROM hd_images WHERE ID_MODULE = ? AND REF_ID = ?", array($module."_ref_".$id, (int) $id));
		
		$this->db->trans_start();
		$this->db->where('ID', $id);
		$this->db->delete('hd_images');
		$fileDelOnDisk = array();
		foreach($fileImageListDetete->result() as $imagedetailDel){
			$this->db->where('ID', $imagedetailDel->ID);
			$this->db->delete('hd_images');
			array_push($fileDelOnDisk, $imagedetailDel->IMAGE_URL);
		}
		
		$this->db->trans_complete();
		
		if ($this->db->trans_status() === TRUE){
			try { if (file_exists($fileDetete->row()->IMAGE_URL)) unlink($fileDetete->row()->IMAGE_URL); } catch (Exception $e) {}
			foreach($fileDelOnDisk as $imagedetailDelonDisk){
				try { if (file_exists($imagedetailDelonDisk)) unlink($imagedetailDelonDisk); } catch (Exception $e) {}
			}
		}
		redirect('admin/manage/elements-module-'.$module, 'location');
	}
	
	public function saveimage($module){	
		$langQuery = get_cookie("admin-language");
				
		$NEW_AFTER_SAVE_ARTICLE = $this->input->post('NEW_AFTER_SAVE_ARTICLE');
		$IMAGE_ARTICLE_UPLOAD = $this->input->post('IMAGE_ARTICLE_UPLOAD');
		$page = $this->input->post('page');		
		$ACTION_EDIT = $this->input->post('ACTION_EDIT');
		$oldImagePath = "";
		if($ACTION_EDIT == "true") $oldImagePath = $this->input->post('IMAGE_URL');		
		$ImageFileName = "";
		
		
		$config = array(
			array(
				'field' => 'NAME_IMG',
				'label' => 'Tên đối tượng',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			)
		);

		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));	
		$this->form_validation->set_rules($config);
		
		$this->load->model('Image', 'contentModel');
		$this->contentModel->loadinput_entry();
		if ($this->form_validation->run() == FALSE)
		{
			$this->contentModel->IMAGE_URL = $IMAGE_ARTICLE_UPLOAD;
			$data = array();
			$data['langQuery'] = $langQuery;
			$data['moduleAllowAction'] = $queryModule->row()->ALLOW_ACTION;
			$data['moduleName'] = $queryModule->row()->NAME_MD;
			$data['moduleID'] = $queryModule->row()->ID_MODULE;
			$data['moduleType'] = $queryModule->row()->TYPE_MD;
			$data['moduleImageWidth'] = $queryModule->row()->IMAGE_WIDTH;
			$data['moduleImageHeight'] = $queryModule->row()->IMAGE_HEIGHT;
			$data['moduleImageRatio'] = $queryModule->row()->IMAGE_RATIO == 1 ? "true" : "false";
			$data['contentModel'] = $this->contentModel;
			$data['viewData'] = array('ACTION_EDIT' => $ACTION_EDIT);
			$data['content'] = 'admin/editimage';
			$this->load->view('admin/master_view', $data);
		}
		else
		{
			if (isset($IMAGE_ARTICLE_UPLOAD) && $IMAGE_ARTICLE_UPLOAD != "" && (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false 
					|| strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/jpeg;base64') !== false || strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false))
			{
				$fileType = ".jpg";
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/png;base64') !== false) {
					$fileType = ".png";
				}
				if (strpos($IMAGE_ARTICLE_UPLOAD, 'data:image/gif;base64') !== false) {
					$fileType = ".gif";
				}
				$ImageFileName = friendlyName($this->contentModel->NAME_IMG).date('YmdHis').$fileType;
				$success = saveBase64Png($ImageFileName, $IMAGE_ARTICLE_UPLOAD);
				if($success){
					$this->contentModel->IMAGE_URL = "imagesUpload/".$ImageFileName;
					try { if (file_exists($oldImagePath)) unlink($oldImagePath); } catch (Exception $e) {}
				}
			}
			else{
				$this->contentModel->IMAGE_URL = $oldImagePath;
			}
			
			if($ACTION_EDIT == "false"){				
				try {
					$this->contentModel->USER_CREATED = $this->session->fullname.'('.$this->session->username.')';
					$this->contentModel->LANGUAGE = $langQuery;
					$this->contentModel->insert_entry();	
					$insert_id = $this->db->insert_id();				
					$editUrl = 'admin/manage/modifyimage-module-'.$module."?id=".$insert_id;
					$this->redirect_after_save($editUrl, $editUrl);
					return;
				} catch (Exception $e) {
					unset($e);
				}
				redirect('admin/manage/elements-module-'.$module, 'location');
			}
			else{
				try {
					$this->contentModel->USER_MODIFIED = $this->session->fullname.'('.$this->session->username.')';
					$this->contentModel->LANGUAGE = $langQuery;
					$this->contentModel->update_entry();
				} catch (Exception $e) {}
				$this->redirect_after_save('admin/manage/modifyimage-module-'.$module.'?id='.(int)$this->input->post('ID'), 'admin/manage/elements-module-'.$module);
			}
		}
	}
	
	
	public function sortimage($module){
		$langQuery = get_cookie("admin-language");
		
		$items = $this->input->post("items");
		$this->db->trans_start();
		for ($i = 0; $i < count($items); $i++) {
			if($items[$i] == "") continue;
			$this->db->query("UPDATE hd_images SET SORT_INDEX = ? WHERE ID = ?", array((int) ($i+1), (int) $items[$i]));
		}
		$this->db->trans_complete();
		if ($this->db->trans_status() === FALSE)
		{
			$arr['success'] = false;
		} else $arr['success'] = true;
		
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	
	public function tooglevisibleimage(){
		$id = $this->input->post("id");
		$visible = $this->posted_flag("visible");
		$this->db->query("UPDATE hd_images SET VISIBLE_IMG = ? WHERE ID = ?", array($visible, (int) $id));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	
	
	// Photos dropped on the gallery of a project or an image. Errors are shown by Dropzone under the photo.
	public function dropzoneupload($module){
		$types = array(IMAGETYPE_JPEG => 'jpg', IMAGETYPE_PNG => 'png', IMAGETYPE_GIF => 'gif', IMAGETYPE_BMP => 'bmp');
		$uploadDir = 'imagesUpload/ActivitiesPhotos';
		$refId = (int) $this->input->get("id");
		$file = isset($_FILES['file']) ? $_FILES['file'] : NULL;
		
		if($refId <= 0 || $file === NULL || is_array($file['name']) || $file['error'] !== UPLOAD_ERR_OK){
			return $this->upload_error('Không nhận được ảnh. Ảnh có thể quá lớn.');
		}
		// The type comes from the content; the name and type sent by the browser are not trusted.
		$info = @getimagesize($file['tmp_name']);
		if($info === FALSE || !isset($types[$info[2]])){
			return $this->upload_error('Chỉ nhận ảnh JPG, PNG, GIF hoặc BMP.');
		}
		
		$name = trim(substr(friendlyName(pathinfo($file['name'], PATHINFO_FILENAME)), 0, 80), '-');
		$filename = $uploadDir.'/'.uniqid(time().'-').($name !== '' ? '-'.$name : '').'.'.$types[$info[2]];
		if(!move_uploaded_file($file['tmp_name'], $filename)){
			return $this->upload_error('Không lưu được ảnh lên máy chủ.');
		}
		
		$this->load->model('Image', 'contentModel');
		$this->contentModel->NAME_IMG = "";
		$this->contentModel->REF_ID = $refId;
		$this->contentModel->IMAGE_URL = $filename;
		$this->contentModel->ID_MODULE = $module."_ref_".$refId;
		$this->contentModel->DATE_CREATED = date('Y-m-d H:i:s');
		$this->contentModel->USER_CREATED = $this->session->fullname.'('.$this->session->username.')';
		$this->db->insert('hd_images', $this->contentModel);
	}
	
	private function upload_error($message)
	{
		$this->output->set_status_header(400)->set_content_type('text/plain', 'utf-8')->set_output($message);
	}
	
	public function deleteimagedetail($module){
		$id = $_GET['id'];
		$refid = $_GET['refid'];
		$fileDetete = $this->db->query("SELECT IMAGE_URL FROM hd_images WHERE ID = ?", array((int) $id));
		$this->db->where('ID', $id);
		$this->db->delete('hd_images');
		if($this->db->affected_rows() > 0) {
			try { if (file_exists($fileDetete->row()->IMAGE_URL)) unlink($fileDetete->row()->IMAGE_URL); } catch (Exception $e) {}
		}
		
		redirect('admin/manage/modifyimage-module-'.$module."?id=".$refid, 'location');
	}
	
	public function deleteimageprjdetail($module){
		$id = $_GET['id'];
		$refid = $_GET['refid'];
		$fileDetete = $this->db->query("SELECT IMAGE_URL FROM hd_images WHERE ID = ?", array((int) $id));
		$this->db->where('ID', $id);
		$this->db->delete('hd_images');
		if($this->db->affected_rows() > 0) {
			try { if (file_exists($fileDetete->row()->IMAGE_URL)) unlink($fileDetete->row()->IMAGE_URL); } catch (Exception $e) {}
		}
		
		redirect('admin/manage/modifyproject-module-'.$module."?id=".$refid, 'location');
	}
	//==============================
	
	public function listgroups($module){
		$langQuery = get_cookie("admin-language");
		
		$queryGroup = $this->db->query("SELECT * FROM hd_groups WHERE ID_MODULE = ?  AND LANGUAGE = ?  ORDER BY SORT_INDEX", array($module, $langQuery));
		$this->load->view("listGroup", array("ListGroupModel" => $queryGroup->result(), "moduleListGroup" => $module));
	}
	
	public function creategroup($module){
		$langQuery = get_cookie("admin-language");
		
		$moduleLoad = $this->input->post("moduleLoad");
		$groupId = $this->input->post("id");
		if(isset($groupId) && $groupId != ""){
			$queryGroup = $this->db->query("SELECT * FROM hd_groups WHERE ID_GR = ?", array($groupId));
			$dataAddGroup = array(
				"addGroupAction" => "UPDATE", 
				"addGroupId" => $groupId ,
				"addGroupName" => $queryGroup->row()->NAME_GR,
				"addGroupDesc" => $queryGroup->row()->DESC_GR,
				"addGroupSortIndex" => $queryGroup->row()->SORT_INDEX,
				"addGroupVisibleGroup" => ($queryGroup->row()->VISIBLE_GR == 1) ? "true" : "false",
				"addGroupNewAfterSave" => "false"
			);
		}
		else{
			$dataAddGroup = array(
				"addGroupAction" => "ADD", 
				"addGroupId" => "",
				"addGroupName" => "",
				"addGroupDesc" => "",
				"addGroupSortIndex" => "",
				"addGroupVisibleGroup" => "true",
				"addGroupNewAfterSave" => "true"
			);
		}
		$this->load->view("addGroup", $dataAddGroup);
	}
	
	
	public function savegroup($module){
		$langQuery = get_cookie("admin-language");
		if($langQuery == null || $langQuery == '') {
			$langQuery = $this->input->post('langQuery');
		}
		$addGroupNewAfterSave = $this->input->post('GROUP_NEW_AFTER_SAVE');
		$ACTION_EDIT = $this->input->post('ACTION');	
				
		$config = array(
			array(
				'field' => 'NAME_GR',
				'label' => 'Tên nhóm/ danh mục',
				'rules' => 'required',
				'errors' => array(
					'required' => 'Vui lòng nhập %s.',
                )
			)
		);

		$queryModule = $this->db->query("SELECT * FROM hd_modules WHERE ID_MODULE = ? LIMIT 1", array($module));	
		$this->form_validation->set_rules($config);
		
		$this->load->model('Group', 'groupModel');
		$this->groupModel->loadinput_entry();
		if ($this->form_validation->run() == FALSE)
		{
			$dataAddGroup = array(
				"addGroupAction" => $ACTION_EDIT, 
				"addGroupId" => $this->groupModel->ID_GR ,
				"addGroupName" => $this->groupModel->NAME_GR,
				"addGroupDesc" => $this->groupModel->DESC_GR,
				"langQueryVal" => $langQuery,
				"addGroupSortIndex" =>  $this->groupModel->SORT_INDEX,
				"addGroupVisibleGroup" => ($this->groupModel->VISIBLE_GR == 1) ? "true" : "false",
				"addGroupNewAfterSave" => ($addGroupNewAfterSave == 1) ? "true" : "false"
			);
			$this->load->view('addGroup', $dataAddGroup);
		}
		else
		{
			if($ACTION_EDIT == "ADD"){				
				$querySortIndex = $this->db->query("SELECT MAX(SORT_INDEX) MAX_SORT_INDEX FROM hd_groups WHERE ID_MODULE = ? AND LANGUAGE = ?", array($module, $langQuery));
				if($querySortIndex->row()->MAX_SORT_INDEX == null) $this->groupModel->SORT_INDEX = 0;
				$this->groupModel->SORT_INDEX = ((int)$querySortIndex->row()->MAX_SORT_INDEX)+1;
				$this->contentModel->LANGUAGE = $langQuery;
				
				$this->groupModel->insert_entry();
			}
			else{
				$this->contentModel->LANGUAGE = $langQuery;
				$this->groupModel->update_entry();
				$this->groupModel->ID_GR = $this->input->post('ID_GR');;
			}
			
			$dataAddGroup = array(
				"addGroupAction" =>  ($addGroupNewAfterSave == 1) ? "ADD" : "UPDATE", 
				"addGroupId" => ($addGroupNewAfterSave == 1) ? "" : $this->groupModel->ID_GR ,
				"addGroupName" => ($addGroupNewAfterSave == 1) ? "" : $this->groupModel->NAME_GR,
				"addGroupDesc" => ($addGroupNewAfterSave == 1) ? "" : $this->groupModel->DESC_GR,
				"addGroupSortIndex" =>  ($addGroupNewAfterSave == 1) ? "" : $this->groupModel->SORT_INDEX,
				"addGroupVisibleGroup" => ($addGroupNewAfterSave == 1) ? "true" : (($this->groupModel->VISIBLE_GR == 1) ? "true" : "false"),
				"addGroupNewAfterSave" => ($addGroupNewAfterSave == 1) ? "true" : "false"
			);
			$this->load->view('addGroup', $dataAddGroup);
		}
	}
	
	public function deletegroup($module){
		$groupId = $this->input->post("id");
		$this->db->where('ID_GR', $groupId);
		$this->db->delete('hd_groups');
		
		header('Content-Type: application/json');
		echo json_encode( array("success" => true ) );
	}
	
	public function tooglevisiblegroup(){
		$groupId = $this->input->post("groupId");
		$visible = $this->posted_flag("visible");
		$this->db->query("UPDATE hd_groups SET VISIBLE_GR = ? WHERE ID_GR = ?", array($visible, (int) $groupId));
		$arr = array();
		if($this->db->affected_rows() > 0)  $arr['success'] = true;
		else  $arr['success'] = false;
		//add the header here 
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}
	
	public function sortgroup($module){
		$langQuery = get_cookie("admin-language");
		
		$items = $this->input->post("items");
		$this->db->trans_start();
		for ($i = 0; $i < count($items); $i++) {
			if($items[$i] == "") continue;
			$this->db->query("UPDATE hd_groups SET SORT_INDEX = ? WHERE ID_GR = ?", array((int) ($i+1), (int) $items[$i]));
		}
		$this->db->trans_complete();
		if ($this->db->trans_status() === FALSE)
		{
			$arr['success'] = false;
		} else $arr['success'] = true;
		
		header('Content-Type: application/json');
		echo json_encode( $arr );
	}


	public function do_upload_file()
	{
			$config['upload_path']          = './uploads/';
			$config['allowed_types']        = 'gif|jpg|png';
			$config['max_size']             = 100;
			$config['max_width']            = 1024;
			$config['max_height']           = 768;

			$this->load->library('upload', $config);
			$this->upload->initialize($config);
			if ( ! $this->upload->do_upload('userfile'))
			{
					$error = array('error' => $this->upload->display_errors());
					$this->load->helper(array('form', 'url'));
					$data['content'] = 'admin/elementRedirectlink';
			}
			else
			{
					$data = array('upload_data' => $this->upload->data());
					$this->load->helper(array('form', 'url'));
					$data['content'] = 'admin/elementRedirectlink';
			}
	}
}









