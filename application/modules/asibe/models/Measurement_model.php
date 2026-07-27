<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Measurement_model extends CI_Model
{
    public function latest_cpl($curriculumCode = NULL, $academicYear = NULL)
    {
        if ($curriculumCode) $this->db->where('curriculum_code',$curriculumCode);
        if ($academicYear) $this->db->where('academic_year',$academicYear);
        return $this->db->order_by('calculated_at','DESC')->order_by('cpl_code')->get('vw_obe_cpl_dashboard')->result_array();
    }

    public function status_counts()
    {
        return $this->db->select('status,COUNT(*) total')->from('vw_obe_cpl_dashboard')->group_by('status')->get()->result_array();
    }

    public function course_contributions($cplId)
    {
        return $this->db->select('rc.code,rc.name,cc.semester_no,occ.ir_level,occ.direct_assessment,occ.weight')
            ->from('obe_course_cpl occ')->join('obe_curriculum_courses cc','cc.id=occ.curriculum_course_id')
            ->join('ref_courses rc','rc.id=cc.course_id')->where('occ.cpl_id',(int)$cplId)
            ->order_by('cc.semester_no')->get()->result_array();
    }
}
