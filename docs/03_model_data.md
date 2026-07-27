# 03. Model Data

## Kelompok tabel

- `sys_*`: pengguna, peran, audit, berkas, API client, log sinkronisasi.
- `ref_*`: cache referensi SIAKAD.
- `obe_curricula`, `obe_graduate_profiles`, `obe_cpls`, `obe_study_materials`, `obe_tracks`, `obe_curriculum_courses`: desain kurikulum.
- `obe_profile_cpl`, `obe_cpl_bk`, `obe_course_cpl`, `obe_course_bk`: relasi kurikulum.
- `obe_rps`, `obe_cpmks`, `obe_cpmk_cpl`, `obe_cpmk_bk`, `obe_sub_cpmks`, `obe_rps_weeks`, `obe_assignments`: RPS.
- `obe_rubrics`, `obe_rubric_dimensions`, `obe_assessments`, `obe_assessment_items`, `obe_assessment_mappings`: blueprint asesmen.
- `obe_student_scores`, `obe_evidences`, `obe_moderations`: pelaksanaan, skor, bukti, dan moderasi.
- `obe_cpmk_results`, `obe_course_cpl_results`, `obe_cpl_results`: hasil terhitung.
- `obe_cqi_actions`, `obe_cqi_updates`: CQI/PPEPP.
- `obe_code_registry`, `obe_code_aliases`, `obe_relation_registry`, `obe_approvals`: kodefikasi, versi, relasi, dan approval.

## Struktur data minimum pengukuran

| Elemen | Implementasi |
|---|---|
| Student_ID | `ref_students.id` dan `student_no`; ekspor audit dapat memakai pseudonim |
| Course_Code | `ref_courses.code` |
| Class/Semester | `ref_course_offerings` + `ref_academic_years` |
| Assessment_Code | `obe_assessments.assessment_code` |
| Item/Dimension | `obe_assessment_items.item_code` |
| Sub-CPMK | `obe_assessment_mappings.sub_cpmk_id` |
| CPMK | `obe_assessment_mappings.cpmk_id` |
| CPL | `obe_assessment_mappings.cpl_id` |
| Score | `obe_student_scores.final_score_100` |
| Weight | `obe_assessment_mappings.weight_*` dan bobot instrumen |
| Evidence_Link | `obe_evidences` + `sys_files` |
| Moderation_Status | `obe_student_scores.moderation_status` dan `obe_moderations` |
| Aggregation_Key | `obe_assessment_mappings.aggregation_key` unik |
| Version/Audit | `calculation_version`, registry kode, approval, dan `sys_audit_logs` |

## Aturan integritas

- Kode kanonik unik.
- Relasi sumber-target unik per versi.
- Satu skor mahasiswa per item asesmen.
- Satu `aggregation_key` untuk satu jalur agregasi yang disahkan.
- Perubahan dokumen aktif menghasilkan versi baru; data historis tidak ditimpa.
- Penghapusan fisik dibatasi; gunakan status `retired`/`deprecated` dan rekam audit.
