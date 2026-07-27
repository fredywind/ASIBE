<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Auth extends MX_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->database();
        $this->load->helper(array('url','form','security'));
        $this->load->library(array('session','securimage_adapter'));
    }

    public function login()
    {
        if ($this->input->method(TRUE) === 'POST') {
            $username = trim((string)$this->input->post('username', TRUE));
            $password = (string)$this->input->post('password', FALSE);
            $captcha = trim((string)$this->input->post('captcha', TRUE));
            if (!$this->securimage_adapter->check($captcha)) {
                $this->session->set_flashdata('error','Kode keamanan tidak sesuai.');
                return redirect('asibe/login');
            }
            if (isset($this->ion_auth)) {
                if ($this->ion_auth->login($username,$password,FALSE)) {
                    return redirect('asibe');
                }
            } else {
                $user = $this->db->get_where('sys_users',array('username'=>$username,'is_active'=>1))->row();
                if ($user && $user->locked_until && strtotime($user->locked_until) > time()) {
                    $this->session->set_flashdata('error','Akun dikunci sementara karena percobaan login berulang.');
                    return redirect('asibe/login');
                }
                if ($user && password_verify($password,$user->password_hash)) {
                    $this->session->sess_regenerate(TRUE);
                    $this->session->set_userdata('asibe_user_id',$user->id);
                    $this->db->where('id',$user->id)->update('sys_users',array('last_login_at'=>date('Y-m-d H:i:s'),'failed_login_count'=>0,'locked_until'=>NULL));
                    return redirect('asibe');
                }
                if ($user) {
                    $failed=(int)$user->failed_login_count+1;
                    $lock=$failed>=5?date('Y-m-d H:i:s',time()+900):NULL;
                    $this->db->where('id',$user->id)->update('sys_users',array('failed_login_count'=>$failed,'locked_until'=>$lock));
                }
            }
            $this->session->set_flashdata('error','Username atau kata sandi tidak valid.');
            return redirect('asibe/login');
        }
        $this->load->view('auth/login');
    }

    public function captcha()
    {
        $this->securimage_adapter->show();
    }

    public function logout()
    {
        if (isset($this->ion_auth)) $this->ion_auth->logout();
        $this->session->sess_destroy();
        redirect('asibe/login');
    }
}
