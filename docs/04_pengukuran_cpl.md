# 04. Pengukuran Ketercapaian CPL

## Alur

1. Dosen menyusun blueprint: item/dimensi → Sub-CPMK → CPMK → CPL.
2. Koordinator/GKM memvalidasi kesesuaian konstruk, target, bobot, rubrik, kriteria kritis, dan keadilan.
3. Dosen menilai bukti langsung pada skala 0–100 dan memberi umpan balik.
4. Skor dimoderasi; skor invalid tidak digunakan.
5. ASIBE menghitung skor CPMK per mahasiswa.
6. CPMK yang memetakan CPL diagregasikan menjadi kontribusi mata kuliah terhadap CPL.
7. Bukti lintas mata kuliah diagregasikan pada level Prodi dengan bobot I-R-M/anchor course yang disahkan.
8. Dashboard menyajikan skor, median, distribusi, persentase tercapai, gap, tren, dan kelompok rentan.
9. Hasil di bawah target atau kegagalan indikator kritis menghasilkan tindakan CQI.
10. Efektivitas tindakan diverifikasi pada siklus berikutnya.

## Formula

Skor CPMK mahasiswa:

`CPMK_k = Σ(skor_bukti_i × bobot_i) / Σ(bobot_i)`

Ketercapaian CPMK:

`% tercapai = jumlah mahasiswa dengan CPMK_k ≥ target / jumlah mahasiswa dengan bukti sah × 100%`

Kontribusi MK ke CPL:

`CPL_MK_j = Σ(CPMK_k terkait × bobot_k) / Σ(bobot_k)`

Agregasi Prodi menggunakan bobot yang ditetapkan dan terdokumentasi berdasarkan level I-R-M, posisi mata kuliah, kekritisan bukti, SKS, serta status anchor course. Sistem tidak memilih bobot secara otomatis tanpa kebijakan Prodi.

## Aturan keputusan contoh

- Skor target CPMK/CPL: 70/100.
- Target proporsi: 75% mahasiswa mencapai target.
- `achieved`: skor dan proporsi memenuhi target serta tidak ada kriteria kritis gagal.
- `attention`: memenuhi target tetapi dekat batas atau ada gap indikator/kelas tertentu.
- `action_required`: skor/proporsi di bawah target, kegagalan kriteria kritis, atau kelemahan berulang.
- `insufficient_data`: bukti valid tidak cukup.

Target di atas adalah data awal prototipe dan wajib ditetapkan melalui keputusan Program Studi.

## No double counting

- Setiap mapping memiliki `aggregation_key`.
- Prosedur CPMK mengambil pasangan unik `assessment_item_id + cpmk_id`, sehingga satu item yang juga memetakan lebih dari satu CPL tidak menggandakan skor CPMK.
- Agregasi CPL hanya menggunakan CPMK dengan `direct_assessment=1`.
- Skor survei/tracer tidak dicampur ke skor bukti langsung kecuali ada keputusan metodologis resmi.

## Kriteria kritis

Integritas, autentisitas, keamanan, privasi, keselamatan, dan etika dapat diberi `critical_flag`. Kegagalan kriteria kritis harus memicu remediasi/asesmen ulang atau keputusan akademik sesuai pedoman, walaupun skor agregat memenuhi target.
