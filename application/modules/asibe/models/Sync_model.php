<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Sync_model extends CI_Model
{
    protected $entities = array(
        'academic-years' => array('table'=>'ref_academic_years','external'=>'external_id','fields'=>array('external_id','code','name','year_start','term','start_date','end_date','is_active','source_updated_at')),
        'lecturers' => array('table'=>'ref_lecturers','external'=>'external_id','fields'=>array('external_id','nidn','employee_no','full_name','email','phone','academic_rank','status','is_active','source_updated_at')),
        'students' => array('table'=>'ref_students','external'=>'external_id','fields'=>array('external_id','student_no','full_name','email','cohort_year','program_code','status','is_active','source_updated_at')),
        'courses' => array('table'=>'ref_courses','external'=>'external_id','fields'=>array('external_id','code','name','credits','program_code','course_type','is_active','source_updated_at'))
    );

    public function upsert_batch($entity, $rows)
    {
        if (!isset($this->entities[$entity])) throw new InvalidArgumentException('Entitas sinkron tidak diizinkan.');
        $cfg=$this->entities[$entity]; $inserted=0; $updated=0; $skipped=0;
        foreach ((array)$rows as $row) {
            $data=array();
            foreach ($cfg['fields'] as $field) if (array_key_exists($field,$row)) $data[$field]=$row[$field];
            if (empty($data[$cfg['external']])) { $skipped++; continue; }
            $data['synced_at']=date('Y-m-d H:i:s');
            $existing=$this->db->select('id')->get_where($cfg['table'],array($cfg['external']=>$data[$cfg['external']]))->row_array();
            if ($existing) { $this->db->where('id',$existing['id'])->update($cfg['table'],$data); $updated++; }
            else { $this->db->insert($cfg['table'],$data); $inserted++; }
        }
        return array('inserted'=>$inserted,'updated'=>$updated,'skipped'=>$skipped);
    }
}
