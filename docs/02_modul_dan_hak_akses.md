# 02. Modul dan Hak Akses

## Modul

| Modul | Fungsi inti |
|---|---|
| Dashboard | Ringkasan master, ketercapaian CPL, status CQI, sinkronisasi, dan alert mutu |
| Kurikulum | Versi kurikulum, Profil Lulusan, CPL, BK, struktur semester, jalur, prasyarat, I-R-M, relasi |
| RPS | Identitas, deskripsi, referensi, CPL/BK, CPMK, Sub-CPMK, rencana mingguan, tugas, kebijakan AI, approval |
| Asesmen | Blueprint, instrumen, item/dimensi, rubrik, target, bukti, skor, umpan balik, remediasi, moderasi |
| Pengukuran | Validasi mapping, agregasi CPMK, kontribusi CPL per MK, agregasi Prodi, drill-down, trend, cohort |
| Kodefikasi | Kode kanonik/alias, versi, status, relasi, pola, duplikasi, migrasi kode lama |
| CQI/PPEPP | Temuan, akar masalah, tindakan, PIC, tenggat, indikator, bukti, verifikasi efektivitas |
| Integrasi SIAKAD | Sinkronisasi master dan log/error/retry |
| Laporan | Excel, PDF, QR verifikasi, portfolio bukti, paket audit/akreditasi |
| Administrasi | Pengguna, peran, hak akses, pengaturan, audit log, penyimpanan, retensi |

## Matriks hak akses ringkas

Legenda: A=approve/decision, M=manage, I=input, V=view, R=review/audit.

| Proses | Pimpinan | Kaprodi | OBE | GKM | Dosen | Laboran | BAAK | Mahasiswa | Mitra |
|---|---|---|---|---|---|---|---|---|---|
| Kebijakan/target | A | M | I | R | V | V | V | V | V |
| Master kurikulum | V/A | A/M | M | R | V/I | V | I | V | V |
| RPS & CPMK | V | A | R/M | R | M | V/I | V | V | V |
| Blueprint/rubrik | V | A | R | R | M | I | V | V | I |
| Skor & umpan balik | V | V | V | R | M | I* | V | V | I* |
| Moderasi | V | A | M | R | I | I | V | V | I |
| Agregasi/dashboard | V/A | A | M | R | V | V | I | V terbatas | V terbatas |
| CQI/PPEPP | A | A/M | M | R | I | I | I | I | I |
| Sinkronisasi SIAKAD | V | A | V | R | V | V | M | V | - |
| Audit/retensi | A | I | I | R | I | I | M | - | - |

`I*`: hanya bila secara formal diberi mandat penilaian menggunakan rubrik yang disahkan. Laboran pada dasarnya mendukung sarana/log, bukan menetapkan keputusan akademik.
