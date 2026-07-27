<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Dashboard extends ASIBE_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model(array('asibe_model','measurement_model'));
    }

    public function index()
    {
        $curriculum = $this->asibe_model->active_curriculum();
        $year = $this->db->where('is_active',1)->get('ref_academic_years')->row_array();
        $data = array(
            'page_title' => 'Dashboard OBE',
            'master_counts' => $this->asibe_model->count_master(),
            'curriculum' => $curriculum,
            'academic_year' => $year,
            'cpl_rows' => ($curriculum && $year) ? $this->measurement_model->latest_cpl($curriculum['code'],$year['code']) : array(),
            'cqi_rows' => $this->db->order_by('priority','DESC')->order_by('due_date')->limit(5)->get('vw_obe_cqi_monitoring')->result_array(),
            'sync_rows' => $this->db->order_by('started_at','DESC')->limit(5)->get('sys_sync_logs')->result_array()
        );
        $this->render('dashboard/index',$data);
    }
}
