<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Measurement extends ASIBE_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('measurement_model');
        $this->load->library('asibe_measurement');
    }

    public function index()
    {
        $rows=$this->measurement_model->latest_cpl();
        $offerings=$this->db->select('o.id,CONCAT(ay.code," / ",rc.code,"-",o.class_code," — ",rc.name) label',FALSE)
            ->from('ref_course_offerings o')->join('ref_academic_years ay','ay.id=o.academic_year_id')->join('ref_courses rc','rc.id=o.course_id')->get()->result_array();
        $this->render('measurement/index',array('page_title'=>'Pengukuran Ketercapaian CPL','rows'=>$rows,'offerings'=>$offerings));
    }

    public function recalculate($offeringId)
    {
        $this->require_roles(array('superadmin','kaprodi','obe_coordinator','gkm_upm'));
        try {
            $validation=$this->asibe_measurement->validate_blueprint($offeringId);
            if (!$validation['valid']) return $this->json_response(array('success'=>FALSE,'message'=>'Blueprint belum valid.','issues'=>$validation['issues']),422);
            $version=$this->asibe_measurement->recalculate_offering($offeringId);
            $this->asibe_audit->log('recalculate','course_offering',$offeringId,NULL,array('version'=>$version));
            return $this->json_response(array('success'=>TRUE,'message'=>'Rekalkulasi CPMK dan kontribusi CPL selesai.','version'=>$version));
        } catch (Exception $e) {
            return $this->json_response(array('success'=>FALSE,'message'=>$e->getMessage()),500);
        }
    }
}
