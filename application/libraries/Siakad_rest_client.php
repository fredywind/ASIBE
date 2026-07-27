<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Siakad_rest_client
{
    protected $CI;
    protected $baseUrl;
    protected $clientId;
    protected $clientSecret;
    protected $timeout;
    protected $verifyTls;
    protected $token;

    public function __construct($params = array())
    {
        $this->CI =& get_instance();
        $this->baseUrl = rtrim(isset($params['base_url']) ? $params['base_url'] : (getenv('SIAKAD_BASE_URL') ?: ''), '/');
        $this->clientId = isset($params['client_id']) ? $params['client_id'] : getenv('SIAKAD_CLIENT_ID');
        $this->clientSecret = isset($params['client_secret']) ? $params['client_secret'] : getenv('SIAKAD_CLIENT_SECRET');
        $this->timeout = (int) (isset($params['timeout']) ? $params['timeout'] : (getenv('SIAKAD_TIMEOUT') ?: 30));
        $this->verifyTls = filter_var(isset($params['verify_tls']) ? $params['verify_tls'] : (getenv('SIAKAD_VERIFY_TLS') ?: TRUE), FILTER_VALIDATE_BOOLEAN);
    }

    public function set_token($token)
    {
        $this->token = $token;
        return $this;
    }

    public function get($path, $query = array())
    {
        $url = $this->baseUrl.'/'.ltrim($path, '/');
        if ($query) {
            $url .= '?'.http_build_query($query);
        }
        return $this->request('GET', $url, NULL);
    }

    public function post($path, $payload)
    {
        return $this->request('POST', $this->baseUrl.'/'.ltrim($path, '/'), $payload);
    }

    protected function request($method, $url, $payload)
    {
        if (!$this->baseUrl) {
            throw new RuntimeException('SIAKAD_BASE_URL belum dikonfigurasi.');
        }
        $ch = curl_init($url);
        $headers = array('Accept: application/json', 'Content-Type: application/json', 'X-Client-ID: '.$this->clientId);
        if ($this->token) {
            $headers[] = 'Authorization: Bearer '.$this->token;
        }
        curl_setopt_array($ch, array(
            CURLOPT_RETURNTRANSFER => TRUE,
            CURLOPT_CUSTOMREQUEST => $method,
            CURLOPT_HTTPHEADER => $headers,
            CURLOPT_TIMEOUT => $this->timeout,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_SSL_VERIFYPEER => $this->verifyTls,
            CURLOPT_SSL_VERIFYHOST => $this->verifyTls ? 2 : 0
        ));
        if ($payload !== NULL) {
            curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($payload));
        }
        $body = curl_exec($ch);
        $errno = curl_errno($ch);
        $error = curl_error($ch);
        $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);
        if ($errno) {
            throw new RuntimeException('Koneksi SIAKAD gagal: '.$error);
        }
        $decoded = json_decode($body, TRUE);
        if ($status < 200 || $status >= 300) {
            throw new RuntimeException('SIAKAD mengembalikan HTTP '.$status.': '.substr($body, 0, 500));
        }
        if (!is_array($decoded)) {
            throw new RuntimeException('Respons SIAKAD bukan JSON yang valid.');
        }
        return $decoded;
    }
}
