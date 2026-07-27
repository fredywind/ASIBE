# Ruang Lingkup dan Batasan Prototipe

## Sudah tersedia

- Skema data lengkap dan seed kurikulum OBE berbasis AI.
- Modul CI3 untuk dashboard, master, kurikulum, RPS, asesmen, pengukuran, CQI, sinkronisasi, laporan, dan API.
- DataTables server-side dengan allowlist kolom dan CSRF.
- SweetAlert2 untuk konfirmasi proses.
- Adapter Securimage, PhpSpreadsheet, mPDF, dan QR Code.
- Contoh prosedur perhitungan CPMK dan kontribusi CPL tanpa duplikasi skor item.
- OpenAPI kontrak SIAKAD.
- Standalone UI demo.

## Belum selesai untuk produksi

- CRUD lengkap seluruh entitas dan seluruh alur approval.
- Form input skor per item/dimensi, upload evidence privat, dan viewer bukti.
- Agregasi CPL tingkat Prodi untuk seluruh semester/kohor dengan anchor course dan bobot I-R-M final.
- Integrasi aktual ke endpoint SIAKAD institusi.
- Pemetaan seluruh CPMK/Sub-CPMK dari semua RPS Semester I–VIII ke database; seed saat ini menyediakan struktur kurikulum penuh dan contoh rinci Dasar Pemrograman.
- Notifikasi email/WhatsApp, job queue, penjadwalan sinkronisasi, dan workflow elektronik.
- Uji beban, penetration test, audit aksesibilitas, DPA/PIA, dan disaster recovery test.
- Validasi formula, target, bobot, kriteria kritis, dan hak akses melalui keputusan resmi Program Studi/institusi.

Paket ini dimaksudkan sebagai fondasi teknis dan prototipe validasi kebutuhan untuk dilanjutkan melalui sprint implementasi.

## Catatan antarmuka v0.1.1

Antarmuka CI3 telah diselaraskan dengan standalone demo v0.1.1: dashboard responsif, pengendalian overflow, learning path, sidebar seluler, login dua panel, dan kompatibilitas DataTables pada viewport sempit. Validasi lintas browser tetap wajib dilakukan pada lingkungan JACAT institusi setelah aset vendor dibangun.
