<?php 
	class User extends CI_Model {

		public $USERNAME;
		public $FULL_NAME;
		public $IS_ADMIN;
		public $LAST_LOGIN;
		public $PASSWORD;
		
		public function loadfromquery($queryData){
			$this->USERNAME = $queryData->USERNAME;
			$this->FULL_NAME = $queryData->FULL_NAME;
			$this->IS_ADMIN = $queryData->IS_ADMIN;
			$this->LAST_LOGIN = $queryData->LAST_LOGIN;
			$this->PASSWORD = $queryData->PASSWORD;
		}
		
		
		/**
		 * User with this name and password, or NULL.
		 * Passwords used to be stored as MD5; such a row is changed to password_hash() at its first login.
		 */
		public function find_by_login($username, $password)
		{
			if(!is_string($username) || !is_string($password)) return NULL;
			
			foreach($this->db->query("SELECT * FROM hd_users WHERE USERNAME = ?", array($username))->result() as $user)
			{
				$isOldHash = preg_match('/^[0-9a-f]{32}$/i', $user->PASSWORD) === 1;
				$isValid = $isOldHash
					? hash_equals(strtolower($user->PASSWORD), md5($password))
					: password_verify($password, $user->PASSWORD);
				if(!$isValid) continue;
				
				if($isOldHash || password_needs_rehash($user->PASSWORD, PASSWORD_DEFAULT))
					$this->db->query("UPDATE hd_users SET PASSWORD = ? WHERE ID = ?", array(password_hash($password, PASSWORD_DEFAULT), (int) $user->ID));
				return $user;
			}
			return NULL;
		}
		
		public function loadinput_entry()
        {
			$this->USERNAME = $_POST['USERNAME'];
			$this->FULL_NAME = $_POST['FULL_NAME'];
			$this->LAST_LOGIN = $_POST['LAST_LOGIN'];
			
			if(!isset($_POST['IS_ADMIN'])) $this->IS_ADMIN = "0";
			else $this->IS_ADMIN = $_POST['IS_ADMIN'];
        }


        public function insert_entry()
        {
			$this->USERNAME = $_POST['USERNAME'];
			$this->FULL_NAME = $_POST['FULL_NAME'];
			$this->LAST_LOGIN = $_POST['LAST_LOGIN'];
			if(!empty($_POST['NEW_PASSWORD'])) $this->PASSWORD = password_hash($_POST['NEW_PASSWORD'], PASSWORD_DEFAULT);
			else unset($this->PASSWORD);
			
			if(!isset($_POST['IS_ADMIN'])) $this->IS_ADMIN = "0";
			else $this->IS_ADMIN = $_POST['IS_ADMIN'];
			
			$this->db->insert('hd_users', $this);
        }

        public function update_entry()
        {
			unset($this->USERNAME);
			$this->FULL_NAME = $_POST['FULL_NAME'];
			$this->LAST_LOGIN = $_POST['LAST_LOGIN'];
			if(!empty($_POST['NEW_PASSWORD'])) $this->PASSWORD = password_hash($_POST['NEW_PASSWORD'], PASSWORD_DEFAULT);
			else unset($this->PASSWORD);
			
			if(!isset($_POST['IS_ADMIN'])) $this->IS_ADMIN = "0";
			else $this->IS_ADMIN = $_POST['IS_ADMIN'];

			$this->db->update('hd_users', $this, array('USERNAME' => $_POST['USERNAME']));
        }

	}
?>