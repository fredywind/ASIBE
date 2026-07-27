# 01. Arsitektur ASIBE

## Tujuan

ASIBE adalah sistem pengelolaan kurikulum dan pengukuran OBE yang memelihara satu rantai data terkontrol:

`PL → CPL → BK → MK → RPS → CPMK → Sub-CPMK → Asesmen/Rubrik → Skor/Bukti → Hasil CPMK/CPL → CQI/PPEPP`

Arsitektur memisahkan **sumber data akademik operasional** dari **data kurikulum dan mutu**. SIAKAD tetap menjadi *system of record* bagi dosen, mahasiswa, tahun akademik, mata kuliah, kelas, penugasan, dan peserta kelas. ASIBE menyimpan cache dengan `external_id` serta metadata sinkronisasi.

## Lapisan

1. **Presentation** — AdminLTE 3.2, Bootstrap 4.6, DataTables, SweetAlert2, Chart.js.
2. **Application** — modul HMVC CI3: Kurikulum, RPS, Asesmen, Pengukuran, CQI, Kodefikasi, Sinkronisasi, Laporan.
3. **Domain services** — `Asibe_code`, `Asibe_measurement`, `Siakad_rest_client`, `Asibe_export`, `Asibe_qrcode`, `Asibe_audit`.
4. **Persistence** — MySQL InnoDB dan penyimpanan berkas privat.
5. **Integration** — REST API SIAKAD, ekspor Excel/PDF, QR verifikasi, notifikasi, dan audit trail.

## Konteks komponen

```text
Pengguna
  │ HTTPS + Login + CAPTCHA + RBAC
  ▼
JACAT / CI 3.1.13 / ASIBE Modules
  ├── Kurikulum & Kodefikasi
  ├── RPS / CPMK / Sub-CPMK
  ├── Asesmen / Rubrik / Bukti
  ├── Pengukuran / Dashboard
  ├── Moderasi / CQI / PPEPP
  ├── Laporan XLSX / PDF / QR
  └── Sinkronisasi REST
       │
       ├── MySQL ASIBE
       ├── Private evidence storage
       └── SIAKAD API (read-only master data)
```

## Keputusan desain

- Nilai akhir mata kuliah **tidak** menjadi nilai CPL secara langsung.
- Skor sumber adalah butir asesmen/dimensi rubrik yang diberi tag Sub-CPMK, CPMK, CPL, bobot, target, dan `aggregation_key`.
- Bukti langsung menjadi sumber utama; survei/tracer/umpan balik menjadi triangulasi.
- `aggregation_key` unik mencegah skor yang sama dihitung berulang.
- I-R-M disimpan pada relasi mata kuliah–CPL dan digunakan sebagai konteks/bobot agregasi setelah disahkan Prodi.
- Versi, status, tanggal berlaku, approval, checksum, dan audit trail dipertahankan untuk setiap entitas kritis.
