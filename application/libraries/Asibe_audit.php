<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Asibe_audit
{
    protected $CI;

    public function __construct()
    {
        $this->CI =& get_instance();
        $this->CI->load->database();
    }

    public function log($action, $entityType, $entityId = NULL, $oldValues = NULL, $newValues = NULL, $actorUserId = NULL)
    {
        if ($actorUserId === NULL && isset($this->CI->current_user) && $this->CI->current_user) {
            $actorUserId = $this->CI->current_user->id;
        }
        $requestId = isset($_SERVER['HTTP_X_REQUEST_ID']) ? $_SERVER['HTTP_X_REQUEST_ID'] : bin2hex(random_bytes(8));
        return $this->CI->db->insert('sys_audit_logs', array(
            'actor_user_id' => $actorUserId,
            'action' => $action,
            'entity_type' => $entityType,
            'entity_id' => $entityId,
            'request_id' => $requestId,
            'ip_address' => $this->CI->input->ip_address(),
            'user_agent' => substr((string) $this->CI->input->user_agent(), 0, 255),
            'old_values' => $oldValues === NULL ? NULL : json_encode($oldValues, JSON_UNESCAPED_UNICODE),
            'new_values' => $newValues === NULL ? NULL : json_encode($newValues, JSON_UNESCAPED_UNICODE)
        ));
    }
}
