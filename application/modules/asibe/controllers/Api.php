<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Api extends MX_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->database();
        $this->load->model('asibe/asibe_model');
    }

    protected function output_json($data,$status=200)
    {
        return $this->output->set_status_header($status)->set_content_type('application/json','utf-8')->set_output(json_encode($data,JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES));
    }

    public function cpl()
    {
        $rows=$this->db->select('canonical_code code,alias_code alias,short_name name,statement,target_score,target_percent,critical_flag,version,status')->where('status','active')->order_by('canonical_code')->get('obe_cpls')->result_array();
        return $this->output_json(array('data'=>$rows,'meta'=>array('count'=>count($rows),'generated_at'=>date(DATE_ATOM))));
    }

    public function trace($code)
    {
        $rows=$this->asibe_model->trace($code);
        return $this->output_json(array('query'=>$code,'data'=>$rows,'meta'=>array('count'=>count($rows),'generated_at'=>date(DATE_ATOM))));
    }
}
