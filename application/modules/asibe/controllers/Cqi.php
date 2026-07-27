<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Cqi extends ASIBE_Controller
{
    public function index()
    {
        $rows=$this->db->order_by('priority','DESC')->order_by('due_date')->get('vw_obe_cqi_monitoring')->result_array();
        $this->render('cqi/index',array('page_title'=>'CQI / PPEPP','rows'=>$rows));
    }
}
