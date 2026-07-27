<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class ASIBE_Controller extends MX_Controller
{
    protected $current_user = NULL;
    protected $asibe_config = array();

    public function __construct()
    {
        parent::__construct();
        $this->config->load('asibe', TRUE);
        $this->asibe_config = (array) $this->config->item('asibe', 'asibe');
        $this->load->database();
        $this->load->helper(array('url', 'html', 'security', 'asibe'));
        $this->load->library(array('session', 'asibe_audit'));

        if (isset($this->ion_auth)) {
            if (!$this->ion_auth->logged_in() && $this->router->fetch_class() !== 'auth') {
                redirect('asibe/login');
            }
            if ($this->ion_auth->logged_in()) {
                $this->current_user = $this->ion_auth->user()->row();
            }
        } else {
            $userId = (int) $this->session->userdata('asibe_user_id');
            if (!$userId && $this->router->fetch_class() !== 'auth') {
                redirect('asibe/login');
            }
            if ($userId) {
                $this->current_user = $this->db->get_where('sys_users', array('id' => $userId, 'is_active' => 1))->row();
            }
        }
    }

    protected function render($view, $data = array())
    {
        $data['current_user'] = $this->current_user;
        $data['asibe'] = $this->asibe_config;
        $data['page_title'] = isset($data['page_title']) ? $data['page_title'] : 'ASIBE';
        $layoutData = $data;
        $layoutData['content'] = $this->load->view($view, $data, TRUE);
        $this->load->view('layouts/admin', $layoutData);
    }

    protected function json_response($payload, $status = 200)
    {
        return $this->output
            ->set_status_header($status)
            ->set_content_type('application/json', 'utf-8')
            ->set_output(json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
    }

    protected function require_roles($roles)
    {
        if (!$this->current_user) {
            show_error('Unauthenticated', 401);
        }
        if (isset($this->ion_auth)) {
            if (!$this->ion_auth->in_group($roles)) {
                show_error('Forbidden', 403);
            }
            return;
        }
        $rows = $this->db->select('r.code')->from('sys_user_roles ur')
            ->join('sys_roles r', 'r.id=ur.role_id')->where('ur.user_id', $this->current_user->id)->get()->result_array();
        $owned = array_column($rows, 'code');
        if (!array_intersect((array) $roles, $owned)) {
            show_error('Forbidden', 403);
        }
    }
}
