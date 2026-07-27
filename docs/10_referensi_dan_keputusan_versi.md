# 10. Referensi dan Keputusan Versi

## Dokumen internal pengembangan OBE

Paket prototipe diturunkan dari rangkaian draf Program Studi yang mencakup:

- Rancangan Profil Lulusan Teknik Informatika Berbasis AI.
- Rancangan CPL dan bahan kajian.
- Struktur kurikulum 144 SKS Semester I–VIII dan tiga jalur keahlian.
- RPS dan matriks relasi CPL–BK–CPMK–Sub-CPMK Semester I–VIII.
- Pedoman Pengukuran Ketercapaian CPL.
- Pedoman Kodefikasi Kurikulum OBE.
- Pedoman Diagram Swimlane Pengukuran CPL.
- Daftar Instrumen dan Paket Template Pengukuran CPL serta Kodefikasi.

## Referensi teknis

- JACAT: https://github.com/Akir4d/JACAT
- CodeIgniter 3.1.13: https://github.com/bcit-ci/CodeIgniter/tree/3.1.13
- AdminLTE 3.2.0: https://github.com/ColorlibHQ/AdminLTE/releases/tag/v3.2.0
- DataTables server-side CI3: https://github.com/fauzan1892/datatables-serverside-ci3
- PhpSpreadsheet: https://github.com/PHPOffice/PhpSpreadsheet
- mPDF: https://github.com/mpdf/mpdf
- chillerlan/php-qrcode: https://github.com/chillerlan/php-qrcode
- Securimage: https://github.com/dapphp/securimage
- SweetAlert2: https://github.com/sweetalert2/sweetalert2

## Keputusan kompatibilitas PHP 7.4

| Komponen | Pin/constraint prototipe | Alasan |
|---|---|---|
| CodeIgniter | 3.1.13 | rilis pemeliharaan terakhir seri CI3 yang ditargetkan pengguna |
| AdminLTE | 3.2.0 | rilis stabil seri AdminLTE 3 |
| PhpSpreadsheet | 1.29.12 | lini 1.29.x untuk kompatibilitas PHP 7.4 |
| mPDF | ^8.0.4 | lini 8 yang mendukung PHP 7.4 |
| php-qrcode | 5.0.2 | lini v5 yang masih mendukung PHP 7.4 |
| Securimage | 3.6.8 | rilis yang memperbaiki kompatibilitas PHP 7.3/7.4 |

Versi harus dikunci melalui `composer.lock` dan `package-lock.json` setelah instalasi berhasil pada lingkungan PHP 7.4 yang sebenarnya. Lakukan regression test sebelum pembaruan.
