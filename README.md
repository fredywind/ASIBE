# ASIBE — Aplikasi Sistem Informasi OBE

**Prototipe integrasi untuk JACAT / CodeIgniter 3.1.13 / PHP 7.4 / MySQL**

ASIBE mengelola rantai keterlacakan kurikulum OBE:

`Profil Lulusan → CPL → Bahan Kajian → Mata Kuliah → CPMK → Sub-CPMK → Instrumen/Rubrik → Bukti → Hasil CPMK/CPL → CQI/PPEPP`

Paket ini adalah **integration overlay** yang dipasang di atas starter JACAT. Karena kode upstream JACAT, CodeIgniter, AdminLTE, dan library pihak ketiga tidak disalin ke paket ini, installer akan menggunakan clone/arsip resmi yang disediakan pengguna dan memasang modul ASIBE, skema MySQL, konfigurasi, aset, serta dokumentasinya.

## Fitur prototipe

- Master kurikulum: versi kurikulum, Profil Lulusan, CPL, BK, mata kuliah, struktur semester, jalur keahlian, relasi dan level I-R-M.
- RPS: CPMK, Sub-CPMK, rencana mingguan, tugas, instrumen, rubrik, bobot, target, dan approval.
- Pengukuran: input/impor skor per butir/dimensi, agregasi Sub-CPMK–CPMK–CPL, persentase ketercapaian, moderasi, *no double counting*, dan *drill-down* bukti.
- CQI/PPEPP: analisis kesenjangan, akar masalah, tindakan, PIC, tenggat, bukti implementasi, dan verifikasi efektivitas.
- Kodefikasi: registry kode kanonik, alias, versi, status, relasi, audit trail, dan validasi duplikasi.
- Integrasi SIAKAD via REST API untuk dosen, mahasiswa, tahun akademik, mata kuliah berjalan, penugasan, dan peserta kelas.
- DataTables server-side, SweetAlert2, ekspor PhpSpreadsheet, mPDF, QR Code, CAPTCHA Securimage, serta audit log.
- Hak akses: Superadmin, Pimpinan, Kaprodi, Koordinator OBE/CPL, GKM/UPM, Dosen, Laboran/PLP, BAAK/Admin Data, Mahasiswa, dan Mitra/Penguji.
- *Standalone demo* tanpa database untuk melihat alur UI utama.

## Target teknologi

| Komponen | Target |
|---|---|
| PHP | 7.4.x |
| Framework | CodeIgniter 3.1.13 |
| Starter | JACAT v2.x (overlay) |
| UI admin | AdminLTE 3.2.0 |
| Database | MySQL 5.7+/8.0 atau MariaDB 10.4+ |
| Data grid | DataTables server-side |
| Notifikasi | SweetAlert2 11 |
| Spreadsheet | phpoffice/phpspreadsheet 1.29.x |
| PDF | mpdf/mpdf 8.x |
| QR | chillerlan/php-qrcode 5.0.2 |
| CAPTCHA | dapphp/securimage 3.6.8 |

> PHP 7.4 dan CodeIgniter 3 merupakan platform warisan. Untuk produksi, tempatkan aplikasi di belakang HTTPS/WAF, batasi akses jaringan, lakukan patch dependensi terjadwal, dan siapkan rencana migrasi jangka menengah.

## Instalasi cepat di atas JACAT

1. Siapkan clone JACAT resmi.
2. Siapkan source CodeIgniter 3.1.13 yang sudah diekstrak.
3. Jalankan:

```bash
chmod +x scripts/*.sh
./scripts/install_into_jacat.sh /var/www/jacat /opt/CodeIgniter-3.1.13
cd /var/www/jacat
composer install --no-dev --optimize-autoloader
npm ci
npm run build:asibe
```

4. Buat database dan impor berurutan:

```bash
mysql -u root -p asibe < database/001_schema.sql
mysql -u root -p asibe < database/002_seed_master_obe.sql
mysql -u root -p asibe < database/003_seed_curriculum.sql
mysql -u root -p asibe < database/004_seed_demo_assessment.sql
mysql -u root -p asibe < database/005_views_and_procedures.sql
```

5. Salin `.env.example` menjadi `.env`, lalu sesuaikan konfigurasi DB, SIAKAD API, dan kunci aplikasi.
6. Tambahkan route dari `application/config/routes_asibe.php` ke `application/config/routes.php`, atau gunakan loader yang disediakan installer.
7. Buka `/asibe`.

## Demo UI tanpa instalasi CI3

```bash
cd standalone_demo
php -S 127.0.0.1:8089
```

Buka `http://127.0.0.1:8089`. Akun demo:

- Username: `admin`
- Password: `ASIBE2026!`
- CAPTCHA: kode yang tampil pada gambar.

Demo ini hanya untuk validasi tampilan dan navigasi; data disimpan pada berkas JSON dan tidak menggantikan modul CI3/MySQL.

## Dokumen utama

- `docs/01_arsitektur.md`
- `docs/02_modul_dan_hak_akses.md`
- `docs/03_model_data.md`
- `docs/04_pengukuran_cpl.md`
- `docs/05_kodefikasi.md`
- `docs/06_integrasi_siakad_rest.md`
- `docs/07_instalasi_ke_jacat.md`
- `docs/08_keamanan_dan_operasi.md`
- `docs/09_uji_penerimaan.md`

## Status

Versi `0.1.1-prototype-ui-fixed`. Belum untuk produksi tanpa *security review*, uji migrasi, uji beban, uji integrasi SIAKAD, validasi formula/bobot CPL oleh Program Studi, dan penetapan hak akses oleh institusi.

## Pembaruan antarmuka v0.1.1

Paket ini telah diselaraskan dengan demo antarmuka v0.1.1. Dashboard, login, learning path, sidebar, kartu, tabel, dan DataTables menggunakan aturan responsif yang lebih ketat agar tidak bertumpuk atau melebar keluar viewport. Setelah mengganti versi lama, lakukan hard refresh browser (`Ctrl+F5` atau `Cmd+Shift+R`). Lihat `docs/11_perbaikan_antarmuka_v0.1.1.md` untuk checklist pengujian.
