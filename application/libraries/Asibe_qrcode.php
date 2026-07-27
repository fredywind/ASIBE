<?php
defined('BASEPATH') OR exit('No direct script access allowed');

use chillerlan\QRCode\QRCode;

class Asibe_qrcode
{
    public function __construct()
    {
        if (!class_exists('chillerlan\\QRCode\\QRCode')) {
            $autoload = FCPATH.'vendor/autoload.php';
            if (is_file($autoload)) {
                require_once $autoload;
            }
        }
    }

    public function data_uri($payload)
    {
        if (!class_exists('chillerlan\\QRCode\\QRCode')) {
            throw new RuntimeException('chillerlan/php-qrcode belum terpasang.');
        }
        return (new QRCode())->render((string) $payload);
    }
}
