# Perbaikan Antarmuka ASIBE v0.1.1

Versi ini menyelaraskan antarmuka prototipe CI3 dengan demo mandiri v0.1.1 yang telah diperbaiki.

## Perubahan utama

- Menghilangkan risiko pergeseran ganda antara sidebar dan area konten.
- Membatasi lebar dan overflow pada `wrapper`, `content-wrapper`, kolom Bootstrap, kartu, DataTables, tabel, dan komponen dashboard.
- Menambahkan grid dashboard responsif: empat kartu metrik, panel ketercapaian CPL, rantai keterlacakan, dan CQI prioritas.
- Mengubah daftar CPL menjadi komponen responsif yang tetap terbaca pada laptop, tablet, dan ponsel.
- Menambahkan learning path responsif Semester I–VIII.
- Menyelaraskan warna, kartu, radius, bayangan, tipografi, badge, tombol, dan form dengan demo UI.
- Mendesain ulang halaman login dua panel dan tetap mempertahankan CAPTCHA Securimage.
- Memperbaiki perilaku sidebar pada perangkat sempit, penutupan melalui navigasi/Escape, serta resize komponen setelah toggle sidebar.
- Membungkus tabel biasa secara otomatis dengan `table-responsive` dan menahan DataTables agar tidak mendorong lebar halaman.
- Menambahkan dukungan `prefers-reduced-motion` dan penyempurnaan fokus visual.

## Pengujian minimum

Uji pada lebar viewport berikut:

- 1440 × 900
- 1366 × 768
- 1024 × 768
- 768 × 1024
- 390 × 844

Periksa halaman:

1. Login dan CAPTCHA.
2. Dashboard.
3. Kurikulum dan learning path.
4. RPS.
5. Asesmen dan DataTables.
6. Pengukuran CPL.
7. CQI/PPEPP.
8. Sinkronisasi SIAKAD.
9. Laporan.

Lakukan hard refresh setelah mengganti aset (`Ctrl+F5` atau `Cmd+Shift+R`).
