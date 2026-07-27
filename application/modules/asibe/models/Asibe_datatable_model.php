<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Asibe_datatable_model extends CI_Model
{
    protected $map = array(
        'profiles' => array('table'=>'obe_graduate_profiles','columns'=>array('canonical_code','name','version','status'),'search'=>array('canonical_code','alias_code','name','description')),
        'cpl' => array('table'=>'obe_cpls','columns'=>array('canonical_code','short_name','target_score','target_percent','status'),'search'=>array('canonical_code','alias_code','short_name','statement')),
        'bk' => array('table'=>'obe_study_materials','columns'=>array('canonical_code','category','name','version','status'),'search'=>array('canonical_code','alias_code','name','scope')),
        'courses' => array('table'=>'ref_courses','columns'=>array('code','name','credits','course_type','is_active'),'search'=>array('code','name','course_type')),
        'cpmk' => array('table'=>'obe_cpmks','columns'=>array('canonical_code','statement','taxonomy_level','target_score','status'),'search'=>array('canonical_code','alias_code','statement','indicator')),
        'subcpmk' => array('table'=>'obe_sub_cpmks','columns'=>array('canonical_code','statement','week_start','week_end','status'),'search'=>array('canonical_code','alias_code','statement','indicator')),
        'codes' => array('table'=>'obe_code_registry','columns'=>array('entity_type','alias_code','canonical_code','version','status'),'search'=>array('entity_type','alias_code','canonical_code'))
    );

    public function process($entity, $request)
    {
        if (!isset($this->map[$entity])) {
            throw new InvalidArgumentException('Entitas DataTable tidak diizinkan.');
        }
        $cfg = $this->map[$entity];
        $draw = isset($request['draw']) ? (int)$request['draw'] : 1;
        $start = isset($request['start']) ? max(0,(int)$request['start']) : 0;
        $length = isset($request['length']) ? min(100,max(10,(int)$request['length'])) : 10;
        $search = isset($request['search']['value']) ? trim($request['search']['value']) : '';

        $total = $this->db->count_all($cfg['table']);
        $this->db->from($cfg['table']);
        if ($search !== '') {
            $this->db->group_start();
            foreach ($cfg['search'] as $i => $column) {
                $i === 0 ? $this->db->like($column,$search) : $this->db->or_like($column,$search);
            }
            $this->db->group_end();
        }
        $filtered = $this->db->count_all_results('', FALSE);

        if (isset($request['order'][0]['column'])) {
            $index = (int)$request['order'][0]['column'];
            $direction = isset($request['order'][0]['dir']) && strtolower($request['order'][0]['dir']) === 'desc' ? 'DESC' : 'ASC';
            if (isset($cfg['columns'][$index])) {
                $this->db->order_by($cfg['columns'][$index],$direction);
            }
        } else {
            $this->db->order_by($cfg['columns'][0],'ASC');
        }
        $rows = $this->db->limit($length,$start)->get()->result_array();
        $data = array();
        foreach ($rows as $row) {
            $line = array();
            foreach ($cfg['columns'] as $column) {
                $line[] = isset($row[$column]) ? $row[$column] : NULL;
            }
            $data[] = $line;
        }
        return array('draw'=>$draw,'recordsTotal'=>$total,'recordsFiltered'=>$filtered,'data'=>$data);
    }
}
