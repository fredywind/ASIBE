<?php
defined('BASEPATH') OR exit('No direct script access allowed');
require_once APPPATH.'core/ASIBE_Controller.php';

class Reports extends ASIBE_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->library(array('asibe_export','asibe_qrcode'));
    }

    public function index()
    {
        $this->render('reports/index',array('page_title'=>'Laporan, Ekspor, dan Portofolio Bukti'));
    }

    public function cpl_xlsx()
    {
        $rows=$this->db->order_by('academic_year','DESC')->order_by('cpl_code')->get('vw_obe_cpl_dashboard')->result_array();
        $data=array();
        foreach($rows as $r) $data[]=array($r['academic_year'],$r['cohort_year'],$r['cpl_code'],$r['short_name'],$r['average_score'],$r['attainment_percent'],$r['status'],$r['calculated_at']);
        $dir=$this->asibe_config['export_path']; if(!is_dir($dir)) mkdir($dir,0770,TRUE);
        $file=$dir.'/rekap-cpl-'.date('Ymd-His').'.xlsx';
        $this->asibe_export->xlsx('Rekap CPL',array('Tahun Akademik','Kohor','CPL','Nama','Rata-rata','Ketercapaian %','Status','Dihitung'),$data,$file);
        return $this->output->set_content_type('application/vnd.openxmlformats-officedocument.spreadsheetml.sheet')->set_header('Content-Disposition: attachment; filename="'.basename($file).'"')->set_output(file_get_contents($file));
    }

    public function cpl_pdf()
    {
        $rows=$this->db->order_by('academic_year','DESC')->order_by('cpl_code')->get('vw_obe_cpl_dashboard')->result_array();
        $html='<h1>Rekap Ketercapaian CPL</h1><table border="1" cellpadding="6" cellspacing="0" width="100%"><tr><th>TA</th><th>Kohor</th><th>CPL</th><th>Nama</th><th>Skor</th><th>%</th><th>Status</th></tr>';
        foreach($rows as $r) $html.='<tr><td>'.html_escape($r['academic_year']).'</td><td>'.html_escape($r['cohort_year']).'</td><td>'.html_escape($r['cpl_code']).'</td><td>'.html_escape($r['short_name']).'</td><td>'.number_format($r['average_score'],2).'</td><td>'.number_format($r['attainment_percent'],2).'</td><td>'.html_escape($r['status']).'</td></tr>';
        $html.='</table><p>Dokumen dihasilkan ASIBE pada '.date('d-m-Y H:i').'.</p>';
        $dir=$this->asibe_config['export_path']; if(!is_dir($dir)) mkdir($dir,0770,TRUE);
        $file=$dir.'/rekap-cpl-'.date('Ymd-His').'.pdf'; $this->asibe_export->pdf($html,$file,'Rekap CPL ASIBE');
        return $this->output->set_content_type('application/pdf')->set_header('Content-Disposition: inline; filename="'.basename($file).'"')->set_output(file_get_contents($file));
    }
}
