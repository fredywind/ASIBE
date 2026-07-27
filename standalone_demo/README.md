# ASIBE Standalone Demo v0.1.1 (Layout Fix)

Demo antarmuka mandiri untuk validasi UI dan alur modul ASIBE (Aplikasi Sistem Informasi OBE).

## Perbaikan v0.1.1

- Memperbaiki penyebab utama layout dashboard bergeser/bertumpuk: kombinasi CSS Grid, sidebar `position: fixed`, dan `margin-left` ganda.
- Menggunakan satu mekanisme offset sidebar agar area konten selalu mengikuti lebar viewport.
- Menambahkan `min-width: 0`, batas lebar kartu, dan penanganan overflow untuk grid, tabel, serta baris ketercapaian CPL.
- Memperbaiki responsivitas pada desktop, laptop, tablet, dan perangkat seluler.
- Menambahkan menu sidebar model drawer pada layar kecil beserta backdrop dan tombol tutup melalui klik, navigasi, atau tombol Escape.
- Memperbaiki tata letak topbar, kartu metrik, tabel, learning path, dan status CPL agar tidak saling menimpa.
- Menambahkan dukungan horizontal scroll lokal pada tabel lebar tanpa membuat seluruh halaman melebar.

## Menjalankan demo

Pastikan PHP tersedia, kemudian jalankan dari folder `standalone_demo`:

```bash
php -S 127.0.0.1:8089
```

Buka:

```text
http://127.0.0.1:8089
```

Akun demo:

```text
Username : admin
Password : ASIBE2026!
```

Masukkan kode CAPTCHA sesuai gambar.

## Catatan browser

Jika sebelumnya pernah membuka v0.1.0, lakukan hard refresh setelah mengganti paket:

- Windows/Linux: `Ctrl + F5`
- macOS: `Cmd + Shift + R`

Atau hapus cache browser untuk alamat demo.

## Target kompatibilitas

- PHP 7.4+
- Chrome/Edge/Firefox versi modern
- Resolusi desktop, laptop 1024 px, tablet, dan seluler minimal 320 px

Demo ini menggunakan data prototipe dan tidak ditujukan sebagai sumber keputusan akademik.
