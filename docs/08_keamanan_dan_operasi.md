# 08. Keamanan dan Operasi

## Baseline keamanan

- HTTPS wajib, HSTS setelah domain stabil.
- Login terpusat JACAT/Ion Auth dengan CAPTCHA Securimage, rate limiting, lockout, regenerasi session, CSRF, secure/HttpOnly/SameSite cookie.
- Password memakai `password_hash`/bcrypt; jangan gunakan MD5/SHA1.
- RBAC dan *least privilege*; cek izin di server, bukan hanya menyembunyikan menu.
- Query Builder/prepared statement; allowlist kolom DataTables; batas panjang pencarian/pagination.
- Validasi tipe, ukuran, MIME, ekstensi, dan malware scan untuk unggahan. Simpan bukti di luar web root dan gunakan ID acak.
- Audit create/update/delete/approve/recalculate/export/login/sync.
- Secret SIAKAD terenkripsi atau berada di secret manager/environment.
- Backup database dan evidence storage; uji restore berkala.
- Pisahkan lingkungan dev/test/prod; jangan gunakan akun demo di produksi.

## Risiko platform

PHP 7.4 dan CodeIgniter 3 adalah platform lama. Mitigasi minimum:

- OS/container yang dipelihara, isolasi jaringan, WAF/reverse proxy, pembatasan akses admin, dan pemindaian dependensi.
- Pin versi dan simpan `composer.lock`/`package-lock.json` setelah berhasil diuji pada PHP 7.4.
- Jangan memakai wildcard pembaruan tanpa regression test.
- Rencana migrasi ke PHP dan framework yang masih aktif didukung harus masuk roadmap institusi.

## Operasi

- Log aplikasi terstruktur dengan request ID.
- Monitoring HTTP error, job sinkronisasi, waktu query, kapasitas disk, backup, dan anomali login.
- Retensi bukti mengikuti kebijakan akademik, SPMI, akreditasi, dan perlindungan data.
- Setiap perubahan formula/bobot/target memiliki versi, notulen, approval, tanggal berlaku, dan dampak pada data historis.
