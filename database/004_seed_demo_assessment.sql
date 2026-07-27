-- ASIBE demo seed: academic period, offering, RPS, CPMK, Sub-CPMK, assessments and scores
SET NAMES utf8mb4;
START TRANSACTION;
SET @curr=(SELECT id FROM obe_curricula WHERE code='TI-OBE-AI-2026');
SET @admin=(SELECT id FROM sys_users WHERE username='admin');

INSERT INTO ref_academic_years(external_id,code,name,year_start,term,start_date,end_date,is_active,synced_at)
VALUES('SIAKAD-AY-2026-ODD','2026-1','2026/2027 Ganjil',2026,'odd','2026-08-24','2026-12-19',1,NOW())
ON DUPLICATE KEY UPDATE is_active=1,start_date=VALUES(start_date),end_date=VALUES(end_date),synced_at=NOW();
SET @ay=(SELECT id FROM ref_academic_years WHERE code='2026-1');

INSERT INTO ref_lecturers(external_id,nidn,employee_no,full_name,email,academic_rank,status,is_active,synced_at) VALUES
('DOS-001','0701018001','D001','Dr. Dosen Koordinator, S.Kom., M.T.','dosen.koordinator@stikma.ac.id','Lektor','tetap',1,NOW()),
('DOS-002','0702028102','D002','Dosen Praktikum, S.Kom., M.Kom.','dosen.praktikum@stikma.ac.id','Asisten Ahli','tetap',1,NOW())
ON DUPLICATE KEY UPDATE full_name=VALUES(full_name),email=VALUES(email),synced_at=NOW();

INSERT INTO ref_students(external_id,student_no,full_name,email,cohort_year,program_code,status,is_active,synced_at) VALUES
('MHS-001','26111001','Alya Pratama','alya@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-002','26111002','Bagas Saputra','bagas@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-003','26111003','Citra Lestari','citra@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-004','26111004','Dimas Kurniawan','dimas@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-005','26111005','Eka Rahma','eka@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-006','26111006','Fajar Hidayat','fajar@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-007','26111007','Gita Maharani','gita@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-008','26111008','Hafiz Ramadhan','hafiz@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-009','26111009','Intan Permata','intan@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-010','26111010','Johan Wijaya','johan@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-011','26111011','Kirana Putri','kirana@demo.asibe',2026,'TI','aktif',1,NOW()),
('MHS-012','26111012','Luthfi Akbar','luthfi@demo.asibe',2026,'TI','aktif',1,NOW())
ON DUPLICATE KEY UPDATE full_name=VALUES(full_name),email=VALUES(email),synced_at=NOW();

SET @course=(SELECT id FROM ref_courses WHERE code='TI1107');
INSERT INTO ref_course_offerings(external_id,academic_year_id,course_id,class_code,capacity,delivery_mode,status,synced_at)
VALUES('KLS-TI1107-A-20261',@ay,@course,'A',30,'blended','running',NOW())
ON DUPLICATE KEY UPDATE capacity=30,delivery_mode='blended',status='running',synced_at=NOW();
SET @off=(SELECT id FROM ref_course_offerings WHERE external_id='KLS-TI1107-A-20261');
INSERT IGNORE INTO ref_teaching_assignments(offering_id,lecturer_id,role,workload_credits)
SELECT @off,id,'coordinator',4 FROM ref_lecturers WHERE external_id='DOS-001';
INSERT IGNORE INTO ref_teaching_assignments(offering_id,lecturer_id,role,workload_credits)
SELECT @off,id,'assistant',2 FROM ref_lecturers WHERE external_id='DOS-002';
INSERT IGNORE INTO ref_class_members(offering_id,student_id,enrollment_status)
SELECT @off,id,'active' FROM ref_students WHERE cohort_year=2026;

SET @cc=(SELECT cc.id FROM obe_curriculum_courses cc JOIN ref_courses rc ON rc.id=cc.course_id WHERE cc.curriculum_id=@curr AND rc.code='TI1107');
INSERT INTO obe_rps(curriculum_course_id,version,description,learning_methods,references_text,ai_usage_policy,status,prepared_by,valid_from)
VALUES(@cc,'0.1','Mata kuliah membangun kemampuan menyelesaikan masalah melalui algoritma dan pemrograman terstruktur, pengujian, debugging, dokumentasi, kolaborasi, dan version control.','Problem-based learning; praktikum; code review; project-based learning; demo dan refleksi.','Downey, Think Python; Severance, Python for Everybody; dokumentasi Python; modul internal.','AI boleh digunakan sebagai tutor atau pemberi alternatif setelah upaya mandiri. Mahasiswa wajib menyimpan log penggunaan, memverifikasi kode, menjelaskan hasil melalui viva/demo, dan bertanggung jawab atas seluruh artefak.','active',@admin,'2026-08-01')
ON DUPLICATE KEY UPDATE description=VALUES(description),learning_methods=VALUES(learning_methods),ai_usage_policy=VALUES(ai_usage_policy);
SET @rps=(SELECT id FROM obe_rps WHERE curriculum_course_id=@cc AND version='0.1');

INSERT INTO obe_cpmks(rps_id,alias_code,canonical_code,sequence_no,statement,taxonomy_level,indicator,target_score,critical_flag,version,status) VALUES
(@rps,'CPMK-1','TI1107-CPMK-01',1,'Mampu menjelaskan dan menggunakan konsep algoritma, tipe data, variabel, operator, input-output, struktur kontrol, fungsi, dan struktur data dasar.','C2-C3','Ketepatan konsep dan hasil program sekurang-kurangnya 70.',70,0,'1.0','active'),
(@rps,'CPMK-2','TI1107-CPMK-02',2,'Mampu merancang algoritma terstruktur menggunakan pseudocode atau diagram alir untuk menyelesaikan masalah sederhana.','C4','Algoritma benar, lengkap, efisien pada skala masalah, dan dapat ditelusuri; skor sekurang-kurangnya 70.',70,0,'1.0','active'),
(@rps,'CPMK-3','TI1107-CPMK-03',3,'Mampu mengimplementasikan algoritma menjadi program terstruktur yang dapat dijalankan dan diuji.','P4-C3','Sekurang-kurangnya 80 persen kasus uji berhasil dan skor rubrik sekurang-kurangnya 70.',70,0,'1.0','active'),
(@rps,'CPMK-4','TI1107-CPMK-04',4,'Mampu melakukan pengujian, pelacakan kesalahan, perbaikan, dan dokumentasi program.','C4-P4','Kasus uji memadai, error dapat ditelusuri, perbaikan tervalidasi, dan dokumentasi dapat digunakan; skor sekurang-kurangnya 70.',70,1,'1.0','active'),
(@rps,'CPMK-5','TI1107-CPMK-05',5,'Mampu mengembangkan aplikasi sederhana secara kolaboratif dengan menerapkan etika, version control, dokumentasi, dan tanggung jawab atas artefak.','C5-P5-A4','Produk berfungsi, kontribusi dapat ditelusuri, penggunaan AI dideklarasikan, dan skor proyek sekurang-kurangnya 70.',70,1,'1.0','active')
ON DUPLICATE KEY UPDATE statement=VALUES(statement),indicator=VALUES(indicator),target_score=VALUES(target_score);

-- CPMK-CPL mapping
INSERT IGNORE INTO obe_cpmk_cpl(cpmk_id,cpl_id,weight,direct_assessment)
SELECT m.id,c.id,1,1 FROM obe_cpmks m JOIN obe_cpls c ON c.curriculum_id=@curr AND c.alias_code='CPL-03' WHERE m.rps_id=@rps AND m.sequence_no IN(1,2,3,4);
INSERT IGNORE INTO obe_cpmk_cpl(cpmk_id,cpl_id,weight,direct_assessment)
SELECT m.id,c.id,1,1 FROM obe_cpmks m JOIN obe_cpls c ON c.curriculum_id=@curr AND c.alias_code='CPL-04' WHERE m.rps_id=@rps AND m.sequence_no IN(2,3,4,5);
INSERT IGNORE INTO obe_cpmk_cpl(cpmk_id,cpl_id,weight,direct_assessment)
SELECT m.id,c.id,1,1 FROM obe_cpmks m JOIN obe_cpls c ON c.curriculum_id=@curr AND c.alias_code='CPL-02' WHERE m.rps_id=@rps AND m.sequence_no=5;

-- CPMK-BK mapping
INSERT IGNORE INTO obe_cpmk_bk(cpmk_id,bk_id,role)
SELECT m.id,b.id,'primary' FROM obe_cpmks m JOIN obe_study_materials b ON b.curriculum_id=@curr AND b.alias_code='BK-14' WHERE m.rps_id=@rps AND m.sequence_no IN(1,3,4);
INSERT IGNORE INTO obe_cpmk_bk(cpmk_id,bk_id,role)
SELECT m.id,b.id,'primary' FROM obe_cpmks m JOIN obe_study_materials b ON b.curriculum_id=@curr AND b.alias_code='BK-12' WHERE m.rps_id=@rps AND m.sequence_no=2;
INSERT IGNORE INTO obe_cpmk_bk(cpmk_id,bk_id,role)
SELECT m.id,b.id,'primary' FROM obe_cpmks m JOIN obe_study_materials b ON b.curriculum_id=@curr AND b.alias_code='BK-05' WHERE m.rps_id=@rps AND m.sequence_no IN(4,5);

-- Sub-CPMK
INSERT INTO obe_sub_cpmks(cpmk_id,alias_code,canonical_code,sequence_no,week_start,week_end,statement,indicator,learning_activity,evidence_type,target_score,version,status) VALUES
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-01'),'S-1.1','TI1107-SCPMK-01-01',1,1,1,'Menjelaskan tahapan penyelesaian masalah komputasional.','Dapat mengidentifikasi input, proses, output, asumsi, dan batasan dengan ketepatan sekurang-kurangnya 70 persen.','Diskusi kasus dan tracing proses.','Kuis/tracing',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-01'),'S-1.2','TI1107-SCPMK-01-02',2,2,2,'Menggunakan variabel, tipe data, operator, dan input-output.','Program berjalan dan hasil sesuai spesifikasi sekurang-kurangnya 70 persen.','Praktikum terbimbing.','Kode dan laporan',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-01'),'S-1.3','TI1107-SCPMK-01-03',3,3,4,'Menggunakan struktur percabangan dan perulangan.','Logika kontrol benar pada kasus normal dan batas.','Praktikum dan latihan adaptif.','Kode dan test case',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-02'),'S-2.1','TI1107-SCPMK-02-01',1,5,5,'Menyusun algoritma menggunakan pseudocode dan diagram alir.','Langkah logis, lengkap, tidak ambigu, dan dapat ditelusuri.','Workshop desain algoritma.','Pseudocode/flowchart',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-02'),'S-2.2','TI1107-SCPMK-02-02',2,6,6,'Memecah masalah menjadi fungsi atau prosedur.','Dekomposisi memiliki kohesi yang baik dan antarmuka jelas.','Pair design dan review.','Desain modular',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-03'),'S-3.1','TI1107-SCPMK-03-01',1,7,7,'Mengimplementasikan algoritma menjadi program terstruktur.','Program dapat dijalankan, hasil benar, dan struktur kode terbaca.','Praktikum implementasi.','Kode program',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-03'),'S-3.2','TI1107-SCPMK-03-02',2,9,9,'Menggunakan struktur data dasar seperti list atau array untuk mengolah kumpulan data.','Operasi penyimpanan dan pengolahan data benar.','Lab praktikum.','Kode dan hasil uji',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-03'),'S-3.3','TI1107-SCPMK-03-03',3,10,10,'Mengolah string dan data berkas sederhana sesuai kebutuhan program.','Input-output berkas benar dan menangani kesalahan dasar.','Lab pemrosesan data.','Kode dan laporan',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-04'),'S-4.1','TI1107-SCPMK-04-01',1,11,11,'Menyusun kasus uji berdasarkan spesifikasi dan kondisi batas.','Kasus uji mencakup jalur utama, alternatif, dan kondisi batas.','Testing workshop.','Test plan',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-04'),'S-4.2','TI1107-SCPMK-04-02',2,12,12,'Melakukan debugging, pelacakan error, dan perbaikan kode berdasarkan bukti.','Akar error ditemukan, perbaikan tepat, dan hasil regresi lulus.','Debugging lab.','Debug log',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-04'),'S-4.3','TI1107-SCPMK-04-03',3,13,13,'Menulis dokumentasi kode, README, petunjuk penggunaan, dan menggunakan version control dasar.','Dokumentasi lengkap, repositori tertata, dan riwayat kontribusi dapat ditelusuri.','Repository workshop.','Repository audit',70,'1.0','active'),
((SELECT id FROM obe_cpmks WHERE canonical_code='TI1107-CPMK-05'),'S-5.1','TI1107-SCPMK-05-01',1,14,15,'Mengembangkan, menguji, mendokumentasikan, dan mendemonstrasikan aplikasi sederhana secara berkelompok.','Produk memenuhi kebutuhan, lulus uji, kontribusi individu dapat ditelusuri, dan demo dapat dipertanggungjawabkan.','Project-based learning.','Proyek, demo, repositori',70,'1.0','active')
ON DUPLICATE KEY UPDATE statement=VALUES(statement),indicator=VALUES(indicator),learning_activity=VALUES(learning_activity);

-- Weekly RPS demo
INSERT INTO obe_rps_weeks(rps_id,week_no,cpmk_codes,sub_cpmk_codes,expected_ability,topics,learning_method,student_activity,time_allocation,assessment_evidence,assessment_weight,references_text) VALUES
(@rps,1,'CPMK-1','S-1.1','Memahami proses pemecahan masalah komputasional.','Problem solving, algoritma, input-proses-output.','Case discussion dan tracing.','Menganalisis kasus dan menyusun IPO.','4 x 50 menit','Kuis/tracing',2,'Downey; modul internal'),
(@rps,2,'CPMK-1','S-1.2','Menggunakan tipe data, variabel, operator, dan I/O.','Tipe data, ekspresi, input-output.','Demonstrasi dan praktikum.','Menulis program sederhana.','4 x 50 menit','Praktikum 1',3,'Python documentation'),
(@rps,3,'CPMK-1','S-1.3','Menerapkan percabangan.','Boolean dan selection.','Hands-on lab.','Menyelesaikan kasus keputusan.','4 x 50 menit','Praktikum 2',3,'Downey'),
(@rps,4,'CPMK-1','S-1.3','Menerapkan perulangan.','Loop dan iterasi.','Hands-on lab.','Menyelesaikan kasus iteratif.','4 x 50 menit','Praktikum 3',4,'Downey'),
(@rps,5,'CPMK-2','S-2.1','Merancang algoritma terstruktur.','Pseudocode dan flowchart.','Design workshop.','Membuat dan mereview algoritma.','4 x 50 menit','Tugas algoritma',8,'Modul internal'),
(@rps,6,'CPMK-2','S-2.2','Mendekomposisi solusi menjadi fungsi.','Modularisasi dan parameter.','Pair design.','Mendesain fungsi dan kontrak.','4 x 50 menit','Design review',7,'Downey'),
(@rps,7,'CPMK-3','S-3.1','Mengimplementasikan desain menjadi program.','Fungsi, modul, scope.','Implementation lab.','Mengimplementasikan algoritma.','4 x 50 menit','Ujian praktik formatif',8,'Python documentation'),
(@rps,8,'CPMK-1,CPMK-2,CPMK-3',NULL,'Mendemonstrasikan penguasaan tahap awal.','Materi minggu 1-7.','UTS teori dan praktik.','Mengerjakan ujian.','4 x 50 menit','UTS',20,'Seluruh referensi'),
(@rps,9,'CPMK-3','S-3.2','Mengolah koleksi data.','List/array dan iterasi.','Lab praktikum.','Membangun program pengolahan data.','4 x 50 menit','Praktikum 4',5,'Python documentation'),
(@rps,10,'CPMK-3','S-3.3','Mengolah string dan berkas.','String, file I/O, exception dasar.','Lab praktikum.','Membaca, mengolah, dan menulis data.','4 x 50 menit','Praktikum 5',5,'Python documentation'),
(@rps,11,'CPMK-4','S-4.1','Merancang pengujian.','Test case, boundary, expected result.','Testing workshop.','Menyusun test plan.','4 x 50 menit','Test plan',5,'Modul testing'),
(@rps,12,'CPMK-4','S-4.2','Melakukan debugging berbasis bukti.','Error, tracing, debugging, regression.','Debugging lab.','Mencatat dan memperbaiki defect.','4 x 50 menit','Debug log',5,'Python debugger docs'),
(@rps,13,'CPMK-4,CPMK-5','S-4.3','Mendokumentasikan dan mengelola versi.','README, docstring, Git dasar.','Repository workshop.','Mengelola repositori dan dokumentasi.','4 x 50 menit','Repository audit',5,'Git documentation'),
(@rps,14,'CPMK-2,CPMK-3,CPMK-4,CPMK-5','S-5.1','Mengembangkan proyek terintegrasi.','Analisis, desain, implementasi, pengujian.','Project-based learning.','Sprint proyek dan review.','4 x 50 menit','Proyek milestone',8,'Seluruh referensi'),
(@rps,15,'CPMK-2,CPMK-3,CPMK-4,CPMK-5','S-5.1','Menyelesaikan dan mendemonstrasikan proyek.','Finalisasi, demo, viva, refleksi.','Project review dan demo.','Demo dan mempertanggungjawabkan artefak.','4 x 50 menit','Proyek akhir',12,'Seluruh referensi'),
(@rps,16,'CPMK-1,CPMK-2,CPMK-3,CPMK-4,CPMK-5',NULL,'Mendemonstrasikan penguasaan integratif.','Ujian praktik dan portofolio.','Final demo/viva.','Mendemonstrasikan produk dan refleksi.','4 x 50 menit','UAS/portofolio',10,'Seluruh referensi')
ON DUPLICATE KEY UPDATE expected_ability=VALUES(expected_ability),topics=VALUES(topics),assessment_evidence=VALUES(assessment_evidence);

-- Rubric
INSERT INTO obe_rubrics(rps_id,rubric_code,name,scale_min,scale_max,version,status)
VALUES(@rps,'RUB-TI1107-PRJ-01','Rubrik Proyek Aplikasi Dasar Pemrograman',1,4,'1.0','active')
ON DUPLICATE KEY UPDATE name=VALUES(name);
SET @rub=(SELECT id FROM obe_rubrics WHERE rubric_code='RUB-TI1107-PRJ-01');
INSERT INTO obe_rubric_dimensions(rubric_id,dimension_code,name,description,weight,critical_flag,descriptors_json) VALUES
(@rub,'D01','Analisis masalah','Ketepatan identifikasi kebutuhan, input, proses, output, asumsi, dan batasan.',0.15,0,'{"4":"lengkap, tepat, dan tervalidasi","3":"tepat dengan kekurangan minor","2":"sebagian tepat","1":"tidak memadai"}'),
(@rub,'D02','Kualitas algoritma','Kebenaran, keterbacaan, modularitas, dan efisiensi solusi.',0.20,0,'{"4":"benar, modular, jelas, efisien","3":"benar dengan kekurangan minor","2":"sebagian benar","1":"tidak dapat digunakan"}'),
(@rub,'D03','Fungsionalitas program','Pemenuhan kebutuhan dan keberhasilan kasus uji.',0.30,1,'{"4":"semua kebutuhan dan kasus uji kritis terpenuhi","3":"sebagian besar terpenuhi","2":"banyak fungsi gagal","1":"tidak berfungsi"}'),
(@rub,'D04','Pengujian dan debugging','Kecukupan kasus uji, bukti debugging, dan regresi.',0.15,1,'{"4":"uji komprehensif dan bukti lengkap","3":"uji memadai","2":"uji terbatas","1":"tanpa bukti valid"}'),
(@rub,'D05','Kode dan dokumentasi','Keterbacaan kode, README, komentar, dan petunjuk penggunaan.',0.10,0,'{"4":"sangat jelas dan dapat direproduksi","3":"jelas","2":"kurang lengkap","1":"tidak memadai"}'),
(@rub,'D06','Kolaborasi, integritas, dan version control','Kontribusi dapat ditelusuri, etika dipatuhi, dan penggunaan AI dideklarasikan.',0.10,1,'{"4":"kontribusi seimbang, autentik, dan transparan","3":"baik dengan kekurangan minor","2":"kontribusi kurang jelas","1":"pelanggaran kritis"}')
ON DUPLICATE KEY UPDATE name=VALUES(name),description=VALUES(description),weight=VALUES(weight),critical_flag=VALUES(critical_flag);

-- Assessments
INSERT INTO obe_assessments(offering_id,rps_id,assessment_code,name,assessment_type,direct_evidence,individual_mode,weight_course,target_score,rubric_id,assessment_date,status,created_by) VALUES
(@off,@rps,'ASM-TI1107-QZ-01','Kuis dan Tracing','quiz',1,'individual',10,70,NULL,'2026-09-10','final',@admin),
(@off,@rps,'ASM-TI1107-ALG-01','Tugas Algoritma','assignment',1,'individual',15,70,NULL,'2026-09-24','final',@admin),
(@off,@rps,'ASM-TI1107-LAB-01','Praktikum Pemrograman','practice',1,'individual',25,70,NULL,'2026-10-29','final',@admin),
(@off,@rps,'ASM-TI1107-UTS-01','UTS Teori dan Praktik','exam',1,'individual',20,70,NULL,'2026-10-15','final',@admin),
(@off,@rps,'ASM-TI1107-PRJ-01','Proyek Aplikasi','project',1,'mixed',25,70,@rub,'2026-12-03','final',@admin),
(@off,@rps,'ASM-TI1107-POR-01','Portofolio Kode dan Refleksi','portfolio',1,'individual',5,70,NULL,'2026-12-10','final',@admin)
ON DUPLICATE KEY UPDATE name=VALUES(name),weight_course=VALUES(weight_course),target_score=VALUES(target_score),status='final';

-- One aggregate item per assessment for a compact prototype; production uses item/rubric dimension granularity.
INSERT INTO obe_assessment_items(assessment_id,item_code,item_type,prompt_text,max_score,weight,critical_flag)
SELECT id,CONCAT(assessment_code,'-I01'),CASE WHEN assessment_type='project' THEN 'rubric_dimension' ELSE 'question' END,name,100,1,CASE WHEN assessment_type IN('project','practice') THEN 1 ELSE 0 END
FROM obe_assessments WHERE offering_id=@off
ON DUPLICATE KEY UPDATE prompt_text=VALUES(prompt_text),critical_flag=VALUES(critical_flag);

-- Map compact demo items to representative Sub-CPMK/CPMK/CPL.
SET @cpl2=(SELECT id FROM obe_cpls WHERE canonical_code='TI-CPL-02');
SET @cpl3=(SELECT id FROM obe_cpls WHERE canonical_code='TI-CPL-03');
SET @cpl4=(SELECT id FROM obe_cpls WHERE canonical_code='TI-CPL-04');
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl3,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl3),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl3),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-01' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-1.3' WHERE a.assessment_code='ASM-TI1107-QZ-01';
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl4,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl4),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl4),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-02' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-2.1' WHERE a.assessment_code='ASM-TI1107-ALG-01';
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl3,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl3),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl3),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-03' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-3.3' WHERE a.assessment_code IN('ASM-TI1107-LAB-01','ASM-TI1107-UTS-01');
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl4,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl4),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl4),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-04' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-4.2' WHERE a.assessment_code='ASM-TI1107-POR-01';
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl2,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl2),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl2),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-05' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-5.1' WHERE a.assessment_code='ASM-TI1107-PRJ-01';
INSERT IGNORE INTO obe_assessment_mappings(assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id,relation_id,weight_to_sub_cpmk,weight_to_cpmk,weight_to_cpl,aggregation_key,active_flag)
SELECT i.id,s.id,m.id,@cpl4,CONCAT('REL-ASM-',i.id,'-',m.id,'-',@cpl4),1,1,1,CONCAT(@off,':',i.id,':',m.id,':',@cpl4),1 FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id JOIN obe_cpmks m ON m.canonical_code='TI1107-CPMK-05' JOIN obe_sub_cpmks s ON s.cpmk_id=m.id AND s.alias_code='S-5.1' WHERE a.assessment_code='ASM-TI1107-PRJ-01';

-- Deterministic scores for demo students (6 assessments x 12 students)
INSERT INTO obe_student_scores(assessment_item_id,student_id,score_raw,score_100,is_valid,scorer_user_id,scored_at,moderation_status,final_score_100,feedback)
SELECT i.id,s.id,
  LEAST(96,GREATEST(56,65 + (MOD(CAST(RIGHT(s.student_no,2) AS UNSIGNED)*7 + i.id*3,31)))),
  LEAST(96,GREATEST(56,65 + (MOD(CAST(RIGHT(s.student_no,2) AS UNSIGNED)*7 + i.id*3,31)))),1,@admin,NOW(),'accepted',
  LEAST(96,GREATEST(56,65 + (MOD(CAST(RIGHT(s.student_no,2) AS UNSIGNED)*7 + i.id*3,31)))),
  'Skor demo untuk validasi dashboard; ganti dengan skor per butir/dimensi rubrik pada implementasi.'
FROM obe_assessment_items i JOIN obe_assessments a ON a.id=i.assessment_id CROSS JOIN ref_students s
WHERE a.offering_id=@off AND s.cohort_year=2026
ON DUPLICATE KEY UPDATE score_raw=VALUES(score_raw),score_100=VALUES(score_100),final_score_100=VALUES(final_score_100),moderation_status='accepted';

-- Register CPMK/Sub-CPMK/instruments/rubric codes
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'CPMK',alias_code,canonical_code,id,version,'active','2026-08-01',@admin FROM obe_cpmks WHERE rps_id=@rps;
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'SCPMK',alias_code,canonical_code,id,version,'active','2026-08-01',@admin FROM obe_sub_cpmks WHERE cpmk_id IN(SELECT id FROM obe_cpmks WHERE rps_id=@rps);
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'ASM',assessment_code,assessment_code,id,'1.0','active','2026-08-01',@admin FROM obe_assessments WHERE offering_id=@off;
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'RUB',rubric_code,rubric_code,id,version,'active','2026-08-01',@admin FROM obe_rubrics WHERE rps_id=@rps;

-- Dashboard demo: representative aggregated results for 10 CPL
INSERT INTO obe_cpl_results(curriculum_id,academic_year_id,cohort_year,cpl_id,average_score,median_score,target_score,attained_students,valid_students,attainment_percent,target_percent,status,calculation_version,calculated_at)
SELECT @curr,@ay,2026,c.id,
  CASE c.alias_code WHEN 'CPL-01' THEN 82.3 WHEN 'CPL-02' THEN 78.7 WHEN 'CPL-03' THEN 76.8 WHEN 'CPL-04' THEN 72.4 WHEN 'CPL-05' THEN 70.8 WHEN 'CPL-06' THEN 74.1 WHEN 'CPL-07' THEN 71.9 WHEN 'CPL-08' THEN 68.6 WHEN 'CPL-09' THEN 73.5 ELSE 77.2 END,
  CASE c.alias_code WHEN 'CPL-01' THEN 83 WHEN 'CPL-02' THEN 79 WHEN 'CPL-03' THEN 77 WHEN 'CPL-04' THEN 73 WHEN 'CPL-05' THEN 71 WHEN 'CPL-06' THEN 75 WHEN 'CPL-07' THEN 72 WHEN 'CPL-08' THEN 69 WHEN 'CPL-09' THEN 74 ELSE 78 END,
  c.target_score,
  CASE c.alias_code WHEN 'CPL-08' THEN 8 WHEN 'CPL-05' THEN 9 WHEN 'CPL-07' THEN 9 ELSE 10 END,
  12,
  CASE c.alias_code WHEN 'CPL-08' THEN 66.67 WHEN 'CPL-05' THEN 75 WHEN 'CPL-07' THEN 75 ELSE 83.33 END,
  c.target_percent,
  CASE WHEN c.alias_code='CPL-08' THEN 'action_required' WHEN c.alias_code IN('CPL-05','CPL-07') THEN 'attention' ELSE 'achieved' END,
  'DEMO-0.1',NOW()
FROM obe_cpls c WHERE c.curriculum_id=@curr
ON DUPLICATE KEY UPDATE average_score=VALUES(average_score),attainment_percent=VALUES(attainment_percent),status=VALUES(status),calculated_at=NOW();

INSERT INTO obe_cqi_actions(action_code,curriculum_id,academic_year_id,cpl_id,source_type,problem_statement,root_cause,action_plan,success_indicator,baseline_value,target_value,pic_user_id,start_date,due_date,priority,status,approval_by,approval_at)
SELECT 'CQI-2026-CPL08-001',@curr,@ay,id,'cpl','Ketercapaian CPL-08 berada di bawah target 75 persen.','Bukti awal menunjukkan praktik cloud dan keamanan belum konsisten antar kelas serta kapasitas lab terbatas.','Standarisasi lab guide, kalibrasi rubrik, penambahan sandbox cloud, tutorial remedial, dan moderasi silang pada asesmen berikutnya.','Minimal 75 persen mahasiswa mencapai skor 70 pada bukti tingkat R/M; tidak ada indikator keamanan kritis di bawah 65.','66.67%','>=75%',@admin,'2026-12-21','2027-06-30','high','approved',@admin,NOW()
FROM obe_cpls WHERE curriculum_id=@curr AND alias_code='CPL-08'
ON DUPLICATE KEY UPDATE problem_statement=VALUES(problem_statement),action_plan=VALUES(action_plan),status='approved';

COMMIT;
