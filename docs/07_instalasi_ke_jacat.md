# 07. Instalasi ke JACAT

## Model distribusi

Paket ASIBE adalah overlay. Kode upstream JACAT, CodeIgniter, AdminLTE, dan library pihak ketiga tidak dibundel. Hal ini memudahkan pembaruan upstream, menjaga atribusi/lisensi, dan mengurangi konflik.

## Langkah

1. Clone JACAT resmi dan checkout target yang telah diuji.
2. Unduh/clone CodeIgniter 3.1.13 resmi.
3. Jalankan `scripts/install_into_jacat.sh <JACAT> <CI-3.1.13>`.
4. Merge dependensi `composer.json` dan `package.json` setelah review.
5. Jalankan Composer memakai PHP 7.4 dan NPM untuk membangun aset AdminLTE 3.2/SweetAlert2/DataTables.
6. Buat database MySQL dan impor `001` sampai `005` berurutan.
7. Konfigurasi `application/config/database.php`, `base_url`, `encryption_key`, session, cookie, CSRF, dan `.env`/secret manager.
8. Buat folder bukti dan ekspor di luar web root jika memungkinkan; beri izin hanya pada user web server.
9. Sesuaikan pemetaan grup Ion Auth JACAT dengan role ASIBE.
10. Uji login, CAPTCHA, RBAC, DataTables, sinkronisasi, kalkulasi, ekspor, audit, backup, dan restore.

## Konfigurasi CI3 wajib direview

```php
$config['composer_autoload'] = FCPATH.'vendor/autoload.php';
$config['csrf_protection'] = TRUE;
$config['csrf_regenerate'] = TRUE;
$config['cookie_secure'] = TRUE; // produksi HTTPS
$config['cookie_httponly'] = TRUE;
$config['sess_driver'] = 'database';
$config['sess_regenerate_destroy'] = TRUE;
```

Gunakan `encryption_key` acak kuat. Jangan menyimpan secret SIAKAD di Git.

## Catatan AdminLTE/JACAT

JACAT menggunakan struktur HMVC dan AdminLTE generasi 3. Overlay menyediakan layout mandiri agar dapat divalidasi. Pada integrasi final, pilih salah satu: (a) gunakan layout ASIBE, atau (b) adaptasikan komponen ASIBE ke layout JACAT. Hindari memuat dua versi jQuery/Bootstrap/AdminLTE pada halaman yang sama.
