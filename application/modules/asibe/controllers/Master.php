<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Master extends ASIBE_Controller
{
    protected $labels = array('profiles'=>'Profil Lulusan','cpl'=>'CPL Program Studi','bk'=>'Bahan Kajian','courses'=>'Mata Kuliah','cpmk'=>'CPMK','subcpmk'=>'Sub-CPMK','codes'=>'Registry Kode');

    public function __construct()
    {
        parent::__construct();
        $this->load->model('asibe_datatable_model');
    }

    public function index($entity='cpl')
    {
        if (!isset($this->labels[$entity])) show_404();
        $this->render('master/index',array('page_title'=>$this->labels[$entity],'entity'=>$entity,'label'=>$this->labels[$entity]));
    }

    public function data($entity)
    {
        try {
            return $this->json_response($this->asibe_datatable_model->process($entity,$this->input->post(NULL,TRUE)));
        } catch (Exception $e) {
            return $this->json_response(array('error'=>$e->getMessage()),400);
        }
    }
}
