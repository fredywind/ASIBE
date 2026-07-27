<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Sync extends ASIBE_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('sync_model');
        $this->load->library('siakad_rest_client');
    }

    public function index()
    {
        $rows=$this->db->order_by('started_at','DESC')->limit(50)->get('sys_sync_logs')->result_array();
        $this->render('sync/index',array('page_title'=>'Sinkronisasi Data SIAKAD','rows'=>$rows));
    }

    public function run($entity)
    {
        $this->require_roles(array('superadmin','baak','kaprodi'));
        $allowed=array('academic-years','lecturers','students','courses');
        if(!in_array($entity,$allowed,TRUE)) return $this->json_response(array('success'=>FALSE,'message'=>'Entitas tidak diizinkan.'),400);
        $started=date('Y-m-d H:i:s');
        $this->db->insert('sys_sync_logs',array('source_code'=>'SIAKAD','entity_type'=>$entity,'sync_mode'=>'manual','started_at'=>$started,'status'=>'running','triggered_by'=>$this->current_user?$this->current_user->id:NULL));
        $logId=$this->db->insert_id();
        try{
            $response=$this->siakad_rest_client->get('/'.$entity,array('updated_since'=>$this->input->get('updated_since',TRUE),'page_size'=>500));
            $rows=isset($response['data'])?$response['data']:$response;
            $result=$this->sync_model->upsert_batch($entity,$rows);
            $this->db->where('id',$logId)->update('sys_sync_logs',array('finished_at'=>date('Y-m-d H:i:s'),'status'=>'success','received_count'=>count($rows),'inserted_count'=>$result['inserted'],'updated_count'=>$result['updated'],'skipped_count'=>$result['skipped']));
            return $this->json_response(array('success'=>TRUE,'message'=>'Sinkronisasi selesai.','result'=>$result));
        }catch(Exception $e){
            $this->db->where('id',$logId)->update('sys_sync_logs',array('finished_at'=>date('Y-m-d H:i:s'),'status'=>'failed','error_count'=>1,'error_message'=>$e->getMessage()));
            return $this->json_response(array('success'=>FALSE,'message'=>$e->getMessage()),500);
        }
    }
}
