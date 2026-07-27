<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Asibe_code
{
    protected $CI;
    protected $patterns = array(
        'PL' => '/^[A-Z0-9]+-PL-[0-9]{2}$/',
        'CPL' => '/^[A-Z0-9]+-CPL-[0-9]{2}$/',
        'BK' => '/^[A-Z0-9]+-BK-[APIN]-[0-9]{2}$/',
        'CPMK' => '/^[A-Z0-9]+-CPMK-[0-9]{2}$/',
        'SCPMK' => '/^[A-Z0-9]+-SCPMK-[0-9]{2}-[0-9]{2}$/',
        'ASM' => '/^ASM-[A-Z0-9]+-[A-Z0-9]+-[0-9]{2}$/',
        'RUB' => '/^RUB-[A-Z0-9]+-[A-Z0-9]+-[0-9]{2}$/',
        'EVD' => '/^EVD-[A-Z0-9-]+$/',
        'CQI' => '/^CQI-[A-Z0-9-]+$/',
        'REL' => '/^REL-[A-Z0-9-]+$/'
    );

    public function __construct()
    {
        $this->CI =& get_instance();
        $this->CI->load->database();
    }

    public function canonical($entityType, $parts)
    {
        $entityType = strtoupper(trim($entityType));
        $parts = array_map(array($this, 'normalize_part'), (array) $parts);
        if ($entityType === 'CPMK') {
            return $parts[0].'-CPMK-'.str_pad((int) $parts[1], 2, '0', STR_PAD_LEFT);
        }
        if ($entityType === 'SCPMK') {
            return $parts[0].'-SCPMK-'.str_pad((int) $parts[1], 2, '0', STR_PAD_LEFT).'-'.str_pad((int) $parts[2], 2, '0', STR_PAD_LEFT);
        }
        return implode('-', array_merge(array($entityType), $parts));
    }

    public function normalize_part($value)
    {
        $value = strtoupper(trim((string) $value));
        $value = preg_replace('/[^A-Z0-9]+/', '-', $value);
        return trim($value, '-');
    }

    public function validate($entityType, $code)
    {
        $entityType = strtoupper($entityType);
        if (!isset($this->patterns[$entityType])) {
            return array('valid' => FALSE, 'message' => 'Pola entitas tidak dikenal.');
        }
        $valid = (bool) preg_match($this->patterns[$entityType], strtoupper($code));
        return array('valid' => $valid, 'message' => $valid ? 'Kode valid.' : 'Kode tidak sesuai pola '.$this->patterns[$entityType]);
    }

    public function is_unique($canonicalCode, $exceptId = NULL)
    {
        $this->CI->db->from('obe_code_registry')->where('canonical_code', $canonicalCode);
        if ($exceptId) {
            $this->CI->db->where('id !=', (int) $exceptId);
        }
        return $this->CI->db->count_all_results() === 0;
    }

    public function register($entityType, $aliasCode, $canonicalCode, $entityPk, $version, $effectiveDate, $userId)
    {
        if (!$this->is_unique($canonicalCode)) {
            throw new RuntimeException('Kode kanonik sudah digunakan: '.$canonicalCode);
        }
        $data = array(
            'entity_type' => strtoupper($entityType),
            'alias_code' => $aliasCode,
            'canonical_code' => $canonicalCode,
            'entity_pk' => $entityPk,
            'version' => $version,
            'status' => 'active',
            'effective_date' => $effectiveDate,
            'created_by' => $userId,
            'checksum' => hash('sha256', strtoupper($entityType).'|'.$canonicalCode.'|'.$version)
        );
        $this->CI->db->insert('obe_code_registry', $data);
        return (int) $this->CI->db->insert_id();
    }
}
