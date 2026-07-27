# 05. Kodefikasi

## Prinsip

Kode harus unik, stabil, tidak mengandung spasi, mudah dibaca, mudah diproses, memiliki versi dan tanggal berlaku, serta tidak digunakan ulang untuk entitas berbeda.

## Pola rekomendasi

| Entitas | Alias | Kode kanonik contoh |
|---|---|---|
| Profil Lulusan | PL-01 | TI-PL-01 |
| CPL | CPL-01 | TI-CPL-01 |
| BK APTIKOM | BK-01 | TI-BK-A-01 |
| BK Penciri | BK-P01 | TI-BK-P-01 |
| Mata Kuliah | TI1107 | TI-MK-TI1107 |
| CPMK | CPMK-01 | TI1107-CPMK-01 |
| Sub-CPMK | S-1.1 | TI1107-SCPMK-01-01 |
| Instrumen | - | ASM-TI1107-PRJ-01 |
| Rubrik | - | RUB-TI1107-PRJ-01 |
| Bukti | - | EVD-TI1107-20261-000001 |
| Relasi | - | REL-MKCPL-00001-001 |
| Hasil kalkulasi | - | RES-CPL-20261-2026-V01 |
| CQI | - | CQI-2026-CPL08-001 |

## Status kode

- `reserved`: sudah dialokasikan, belum digunakan.
- `active`: berlaku dan dapat digunakan.
- `deprecated`: masih dapat dibaca untuk kompatibilitas, tidak dipakai pada data baru.
- `retired`: tidak berlaku; tetap disimpan untuk audit sejarah.

## Versioning

Perubahan redaksional non-substantif dapat menaikkan versi minor. Perubahan kemampuan, target, relasi asesmen, atau makna entitas harus menghasilkan versi baru dan proses approval. Kode kanonik tidak diubah hanya karena nama tampilan berubah.

## Registry dan relasi

`obe_code_registry` menjadi master identitas; `obe_code_aliases` menyimpan kode lama/eksternal; `obe_relation_registry` menyimpan source, target, bobot, I-R-M, direct flag, versi, status, dan tanggal berlaku.
