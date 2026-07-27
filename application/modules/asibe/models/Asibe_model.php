<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Asibe_model extends CI_Model
{
    protected $entities = array(
        'profiles' => array('table'=>'obe_graduate_profiles','pk'=>'id','code'=>'canonical_code','name'=>'name','status'=>'status'),
        'cpl' => array('table'=>'obe_cpls','pk'=>'id','code'=>'canonical_code','name'=>'short_name','status'=>'status'),
        'bk' => array('table'=>'obe_study_materials','pk'=>'id','code'=>'canonical_code','name'=>'name','status'=>'status'),
        'courses' => array('table'=>'ref_courses','pk'=>'id','code'=>'code','name'=>'name','status'=>'is_active'),
        'cpmk' => array('table'=>'obe_cpmks','pk'=>'id','code'=>'canonical_code','name'=>'statement','status'=>'status'),
        'subcpmk' => array('table'=>'obe_sub_cpmks','pk'=>'id','code'=>'canonical_code','name'=>'statement','status'=>'status'),
        'codes' => array('table'=>'obe_code_registry','pk'=>'id','code'=>'canonical_code','name'=>'entity_type','status'=>'status')
    );

    public function entity_config($entity)
    {
        if (!isset($this->entities[$entity])) {
            throw new InvalidArgumentException('Entitas tidak diizinkan.');
        }
        return $this->entities[$entity];
    }

    public function find($entity, $id)
    {
        $cfg = $this->entity_config($entity);
        return $this->db->get_where($cfg['table'], array($cfg['pk'] => (int) $id))->row_array();
    }

    public function count_master()
    {
        return array(
            'profiles' => $this->db->where('status','active')->count_all_results('obe_graduate_profiles'),
            'cpl' => $this->db->where('status','active')->count_all_results('obe_cpls'),
            'bk' => $this->db->where('status','active')->count_all_results('obe_study_materials'),
            'courses' => $this->db->where('is_active',1)->count_all_results('ref_courses'),
            'cpmk' => $this->db->where('status','active')->count_all_results('obe_cpmks'),
            'subcpmk' => $this->db->where('status','active')->count_all_results('obe_sub_cpmks')
        );
    }

    public function active_curriculum()
    {
        return $this->db->where_in('status', array('active','approved','review','draft'))->order_by('id','DESC')->get('obe_curricula')->row_array();
    }

    public function curriculum_courses($curriculumId)
    {
        return $this->db->select('cc.*,rc.code course_code,rc.name course_name,t.name track_name')
            ->from('obe_curriculum_courses cc')->join('ref_courses rc','rc.id=cc.course_id')
            ->join('obe_tracks t','t.id=cc.track_id','left')->where('cc.curriculum_id',(int)$curriculumId)
            ->order_by('cc.semester_no')->order_by('cc.sequence_no')->get()->result_array();
    }

    public function trace($code)
    {
        return $this->db->where('profile_code',$code)->or_where('cpl_code',$code)->or_where('bk_code',$code)
            ->or_where('course_code',$code)->or_where('cpmk_code',$code)->or_where('sub_cpmk_code',$code)
            ->get('vw_obe_curriculum_traceability')->result_array();
    }
}
