<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Assessment extends ASIBE_Controller
{
    public function index()
    {
        $rows=$this->db->select('a.*,rc.code course_code,rc.name course_name,o.class_code,ay.name academic_year,r.rubric_code')
            ->from('obe_assessments a')->join('ref_course_offerings o','o.id=a.offering_id')->join('ref_courses rc','rc.id=o.course_id')
            ->join('ref_academic_years ay','ay.id=o.academic_year_id')->join('obe_rubrics r','r.id=a.rubric_id','left')
            ->order_by('a.assessment_date','DESC')->get()->result_array();
        $this->render('assessment/index',array('page_title'=>'Instrumen, Rubrik, dan Bukti Asesmen','rows'=>$rows));
    }
}
