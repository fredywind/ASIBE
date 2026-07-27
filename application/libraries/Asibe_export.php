<?php
defined('BASEPATH') OR exit('No direct script access allowed');

use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Mpdf\Mpdf;

class Asibe_export
{
    public function __construct()
    {
        if (!class_exists('PhpOffice\\PhpSpreadsheet\\Spreadsheet') || !class_exists('Mpdf\\Mpdf')) {
            $autoload = FCPATH.'vendor/autoload.php';
            if (is_file($autoload)) {
                require_once $autoload;
            }
        }
    }

    public function xlsx($title, $headers, $rows, $filename)
    {
        if (!class_exists('PhpOffice\\PhpSpreadsheet\\Spreadsheet')) {
            throw new RuntimeException('PhpSpreadsheet belum terpasang.');
        }
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();
        $sheet->setTitle(substr(preg_replace('/[\\\\\/\?\*\[\]:]/', '-', $title), 0, 31));
        $sheet->fromArray($headers, NULL, 'A1');
        $sheet->fromArray($rows, NULL, 'A2');
        $lastColumn = $sheet->getHighestColumn();
        $sheet->getStyle('A1:'.$lastColumn.'1')->getFont()->setBold(TRUE);
        foreach (range('A', $lastColumn) as $column) {
            $sheet->getColumnDimension($column)->setAutoSize(TRUE);
        }
        $writer = new Xlsx($spreadsheet);
        $writer->save($filename);
        return $filename;
    }

    public function pdf($html, $filename, $title = 'ASIBE')
    {
        if (!class_exists('Mpdf\\Mpdf')) {
            throw new RuntimeException('mPDF belum terpasang.');
        }
        $mpdf = new Mpdf(array('format' => 'A4-L', 'tempDir' => sys_get_temp_dir().'/asibe-mpdf'));
        $mpdf->SetTitle($title);
        $mpdf->WriteHTML($html);
        $mpdf->Output($filename, \Mpdf\Output\Destination::FILE);
        return $filename;
    }
}
