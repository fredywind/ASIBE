<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Securimage_adapter
{
    protected $image;

    public function __construct($params = array())
    {
        if (!class_exists('Securimage')) {
            $autoload = FCPATH.'vendor/autoload.php';
            if (is_file($autoload)) {
                require_once $autoload;
            }
        }
        if (!class_exists('Securimage')) {
            throw new RuntimeException('Securimage belum terpasang. Jalankan composer install.');
        }
        $defaults = array(
            'namespace' => isset($params['namespace']) ? $params['namespace'] : 'asibe_login',
            'image_width' => 220,
            'image_height' => 70,
            'code_length' => 5,
            'num_lines' => 5,
            'noise_level' => 3,
            'use_wordlist' => FALSE,
            'perturbation' => 0.65
        );
        $this->image = new Securimage(array_merge($defaults, $params));
    }

    public function show()
    {
        $this->image->show();
    }

    public function check($code)
    {
        return (bool) $this->image->check($code);
    }
}
