<?php
defined('BASEPATH') OR exit('No direct script access allowed');

if (!function_exists('asibe_e')) {
    function asibe_e($value) {
        return html_escape((string) $value);
    }
}

if (!function_exists('asibe_status_badge')) {
    function asibe_status_badge($status) {
        $map = array(
            'achieved' => 'success', 'active' => 'success', 'approved' => 'success', 'effective' => 'success',
            'attention' => 'warning', 'review' => 'warning', 'pending' => 'warning', 'in_progress' => 'info',
            'action_required' => 'danger', 'failed' => 'danger', 'rejected' => 'danger', 'not_effective' => 'danger',
            'draft' => 'secondary', 'retired' => 'dark', 'insufficient_data' => 'secondary'
        );
        $class = isset($map[$status]) ? $map[$status] : 'secondary';
        return '<span class="badge badge-'.$class.'">'.html_escape(str_replace('_',' ',strtoupper($status))).'</span>';
    }
}

if (!function_exists('asibe_percent')) {
    function asibe_percent($value, $decimals = 2) {
        return number_format((float) $value, $decimals, ',', '.').'%';
    }
}

if (!function_exists('asibe_moneyless_number')) {
    function asibe_moneyless_number($value, $decimals = 2) {
        return number_format((float) $value, $decimals, ',', '.');
    }
}
