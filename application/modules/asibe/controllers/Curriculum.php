<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Curriculum extends ASIBE_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('asibe_model');
    }

    public function index()
    {
        $curr=$this->asibe_model->active_curriculum();
        $this->render('curriculum/index',array('page_title'=>'Struktur Kurikulum','curriculum'=>$curr,'courses'=>$curr?$this->asibe_model->curriculum_courses($curr['id']):array()));
    }

    public function traceability()
    {
        $rows=$this->db->select('curriculum_code,cpl_code,cpl_name,bk_code,bk_name,course_code,course_name,semester_no,ir_level,cpmk_code,sub_cpmk_code')
            ->from('vw_obe_curriculum_traceability')->where('cpl_code IS NOT NULL',NULL,FALSE)->limit(500)->get()->result_array();
        $this->render('curriculum/traceability',array('page_title'=>'Matriks Keterlacakan','rows'=>$rows));
    }
}
