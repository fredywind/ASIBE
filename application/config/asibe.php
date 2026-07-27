<?php
defined('BASEPATH') OR exit('No direct script access allowed');

$config['asibe'] = array(
    'version' => '0.1.1-prototype-ui-fixed',
    'program_code' => 'TI',
    'default_curriculum' => 'TI-OBE-AI-2026',
    'default_cpmk_target' => 70.0,
    'default_cpl_target_score' => 70.0,
    'default_cpl_target_percent' => 75.0,
    'calculation_version' => 'ASIBE-ALG-1.0',
    'direct_evidence_only' => TRUE,
    'prevent_double_counting' => TRUE,
    'irm_weights' => array('I' => 0.50, 'R' => 0.80, 'M' => 1.00, 'I/R' => 0.70, 'R/M' => 0.90),
    'evidence_path' => getenv('ASIBE_EVIDENCE_PATH') ?: FCPATH.'uploads/asibe/evidence',
    'export_path' => getenv('ASIBE_EXPORT_PATH') ?: FCPATH.'uploads/asibe/exports',
    'captcha_namespace' => 'asibe_login',
    'session_regenerate_seconds' => 300,
    'roles' => array(
        'superadmin','pimpinan','kaprodi','obe_coordinator','gkm_upm',
        'lecturer','laboran','baak','student','partner_examiner'
    ),
    'menus' => array(
        'dashboard' => 'Dashboard',
        'curriculum' => 'Kurikulum & Relasi',
        'rps' => 'RPS, CPMK & Sub-CPMK',
        'assessment' => 'Asesmen & Rubrik',
        'measurement' => 'Pengukuran CPL',
        'cqi' => 'CQI / PPEPP',
        'codification' => 'Kodefikasi',
        'sync' => 'Sinkronisasi SIAKAD',
        'reports' => 'Laporan & Bukti'
    )
);
