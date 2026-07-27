# 06. Integrasi SIAKAD melalui REST API

## Prinsip

- SIAKAD adalah sumber resmi master dosen, mahasiswa, tahun akademik, mata kuliah, kelas, penugasan dosen, dan peserta.
- ASIBE tidak mengubah data SIAKAD melalui prototipe ini; arah integrasi utama adalah read-only.
- Semua objek memiliki `external_id` unik dan `source_updated_at`.
- Sinkronisasi bersifat idempotent: data di-*upsert* berdasarkan `external_id`.
- Gunakan HTTPS, verifikasi TLS, OAuth2 client credentials atau token berumur pendek, pembatasan IP bila memungkinkan, dan rotasi secret.

## Endpoint minimum

- `GET /academic-years`
- `GET /lecturers`
- `GET /students`
- `GET /courses`
- `GET /course-offerings?academic_year=...`
- `GET /course-offerings/{external_id}/lecturers`
- `GET /course-offerings/{external_id}/members`

Kontrak contoh tersedia pada `openapi/siakad-asibe.yaml`.

## Strategi sinkronisasi

1. Full sync awal.
2. Incremental sync memakai `updated_since` atau cursor.
3. Upsert dalam transaksi per halaman/batch.
4. Validasi foreign key dan karantina data yang referensinya belum tersedia.
5. Catat jumlah diterima, baru, diperbarui, dilewati, error, cursor, waktu mulai/selesai.
6. Retry eksponensial hanya untuk error sementara; jangan retry otomatis pada error validasi data.
7. Rekonsiliasi berkala dengan total resmi SIAKAD.

## Privasi

ASIBE hanya mengambil atribut yang dibutuhkan. NIK, alamat rinci, data kesehatan, keuangan, atau data sensitif lain tidak boleh ditarik tanpa dasar kebutuhan dan persetujuan tata kelola. Ekspor analitik sebaiknya menggunakan ID pseudonim.
