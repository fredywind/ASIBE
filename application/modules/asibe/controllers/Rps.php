<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Rps extends ASIBE_Controller
{
    public function index()
    {
        $rows=$this->db->select('r.id,rc.code course_code,rc.name course_name,cc.semester_no,r.version,r.status,r.valid_from,COUNT(DISTINCT m.id) cpmk_count,COUNT(DISTINCT s.id) sub_count')
            ->from('obe_rps r')->join('obe_curriculum_courses cc','cc.id=r.curriculum_course_id')->join('ref_courses rc','rc.id=cc.course_id')
            ->join('obe_cpmks m','m.rps_id=r.id','left')->join('obe_sub_cpmks s','s.cpmk_id=m.id','left')
            ->group_by(array('r.id','rc.code','rc.name','cc.semester_no','r.version','r.status','r.valid_from'))->order_by('cc.semester_no')->get()->result_array();
        $this->render('rps/index',array('page_title'=>'RPS, CPMK, dan Sub-CPMK','rows'=>$rows));
    }
}
