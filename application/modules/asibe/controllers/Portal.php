<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Portal extends ASIBE_Controller
{
    public function index()
    {
        $roles=array();
        if($this->current_user){
            $roles=$this->db->select('r.code,r.name')->from('sys_user_roles ur')->join('sys_roles r','r.id=ur.role_id')->where('ur.user_id',$this->current_user->id)->get()->result_array();
        }
        $this->render('portal/index',array('page_title'=>'Portal Pengguna','roles'=>$roles));
    }
}
