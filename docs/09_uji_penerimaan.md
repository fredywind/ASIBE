# 09. Uji Penerimaan Prototipe

## Kriteria minimum

| ID | Skenario | Hasil yang diharapkan |
|---|---|---|
| UAT-01 | Login benar + CAPTCHA benar | Masuk dan session diregenerasi |
| UAT-02 | CAPTCHA/password salah berulang | Gagal, tercatat, dan akun/IP dibatasi sesuai kebijakan |
| UAT-03 | Role mahasiswa membuka menu admin | Ditolak server dengan 403 |
| UAT-04 | Sinkron master yang sama dua kali | Tidak duplikat; baris diperbarui berdasarkan external_id |
| UAT-05 | Tambah PL/CPL/BK dengan kode duplikat | Ditolak oleh validasi dan constraint |
| UAT-06 | Sub-CPMK tanpa CPMK induk | Ditolak oleh foreign key/validasi |
| UAT-07 | Instrumen langsung memiliki item tanpa mapping | Blueprint dinyatakan tidak valid |
| UAT-08 | Skor belum dimoderasi/invalid | Tidak dipakai sesuai kebijakan |
| UAT-09 | Satu item memetakan dua CPL | Skor CPMK tidak tergandakan |
| UAT-10 | Rekalkulasi kelas | Hasil CPMK dan course-CPL dibuat dengan calculation_version baru |
| UAT-11 | CPL di bawah target | Status action_required/attention dan CQI dapat dibuat |
| UAT-12 | Ekspor Excel/PDF | File terbuka, metadata benar, dan audit ekspor tercatat |
| UAT-13 | QR verifikasi | QR mengarah ke URL verifikasi yang tidak membuka data privat |
| UAT-14 | Audit perubahan | Actor, waktu, IP, entitas, nilai lama/baru tersedia |
| UAT-15 | Backup dan restore | Data, file, relasi, versi, dan checksum pulih konsisten |

## Uji nonfungsional

- Uji keamanan OWASP dasar, dependency audit, upload test, session fixation, CSRF, IDOR, SQL injection, XSS, brute force, dan permission bypass.
- Uji performa DataTables pada minimal 100 ribu skor dan 1 juta relasi skor-item bila proyeksi memerlukan.
- Uji konsistensi agregasi dengan dataset pembanding yang dihitung manual.
- Uji integrasi SIAKAD untuk pagination, rate limit, timeout, retry, perubahan data, dan data referensi yang datang terlambat.
- Uji aksesibilitas halaman utama dan dashboard.
