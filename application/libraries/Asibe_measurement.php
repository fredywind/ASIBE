<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Asibe_measurement
{
    protected $CI;
    protected $config = array();

    public function __construct()
    {
        $this->CI =& get_instance();
        $this->CI->load->database();
        $this->CI->config->load('asibe', TRUE);
        $this->config = (array) $this->CI->config->item('asibe', 'asibe');
    }

    public function recalculate_offering($offeringId, $version = NULL)
    {
        $offeringId = (int) $offeringId;
        $version = $version ?: $this->config['calculation_version'].'-'.date('YmdHis');
        $this->CI->db->trans_start();
        $this->CI->db->query('CALL sp_recalculate_offering_all(?,?)', array($offeringId, $version));
        while ($this->CI->db->conn_id->more_results() && $this->CI->db->conn_id->next_result()) { /* flush */ }
        $this->CI->db->trans_complete();
        if (!$this->CI->db->trans_status()) {
            throw new RuntimeException('Rekalkulasi gagal. Periksa mapping, skor, dan log database.');
        }
        return $version;
    }

    public function cpmk_summary($offeringId, $version)
    {
        return $this->CI->db->select('m.canonical_code,m.statement,AVG(r.score) average_score,SUM(r.attained) attained_students,COUNT(*) valid_students')
            ->from('obe_cpmk_results r')->join('obe_cpmks m', 'm.id=r.cpmk_id')
            ->where('r.offering_id', (int) $offeringId)->where('r.calculation_version', $version)
            ->group_by(array('m.id','m.canonical_code','m.statement'))->order_by('m.sequence_no')->get()->result_array();
    }

    public function cpl_summary($curriculumCode, $academicYearCode, $cohort = NULL)
    {
        $this->CI->db->from('vw_obe_cpl_dashboard')->where('curriculum_code', $curriculumCode)->where('academic_year', $academicYearCode);
        if ($cohort !== NULL) {
            $this->CI->db->where('cohort_year', (int) $cohort);
        }
        return $this->CI->db->order_by('cpl_code')->get()->result_array();
    }

    public function validate_blueprint($offeringId)
    {
        $issues = array();
        $unmapped = $this->CI->db->select('a.assessment_code,i.item_code')->from('obe_assessment_items i')
            ->join('obe_assessments a', 'a.id=i.assessment_id')->join('obe_assessment_mappings m', 'm.assessment_item_id=i.id', 'left')
            ->where('a.offering_id', (int) $offeringId)->where('a.direct_evidence', 1)->where('m.id IS NULL', NULL, FALSE)->get()->result_array();
        foreach ($unmapped as $row) {
            $issues[] = 'Butir belum dipetakan: '.$row['assessment_code'].' / '.$row['item_code'];
        }
        $duplicates = $this->CI->db->select('aggregation_key,COUNT(*) total')->from('obe_assessment_mappings')
            ->where('active_flag', 1)->group_by('aggregation_key')->having('COUNT(*) >', 1)->get()->result_array();
        foreach ($duplicates as $row) {
            $issues[] = 'Aggregation key duplikat: '.$row['aggregation_key'];
        }
        return array('valid' => empty($issues), 'issues' => $issues);
    }

    public function status_from_metrics($score, $percent, $targetScore, $targetPercent, $criticalFailed = FALSE)
    {
        if ($criticalFailed || $score < $targetScore || $percent < $targetPercent) {
            return 'action_required';
        }
        if ($score < ($targetScore + 5) || $percent < ($targetPercent + 5)) {
            return 'attention';
        }
        return 'achieved';
    }
}
