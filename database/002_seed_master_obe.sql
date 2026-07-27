-- ASIBE master seed: roles, prototype admin, curriculum, PL, CPL, and BK
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO sys_roles(code,name,description) VALUES
('superadmin','Super Administrator','Konfigurasi sistem, pengguna, integrasi, dan seluruh modul'),
('pimpinan','Pimpinan','Persetujuan kebijakan, target mutu, sumber daya, dan CQI lintas unit'),
('kaprodi','Ketua Program Studi','Pemilik proses akademik dan kurikulum program studi'),
('obe_coordinator','Koordinator OBE/CPL','Pemetaan, agregasi, dashboard, analisis CPL, dan koordinasi CQI'),
('gkm_upm','GKM/UPM','Moderasi, audit mutu, validasi bukti, dan verifikasi efektivitas'),
('lecturer','Dosen/Koordinator MK','RPS, asesmen, penskoran, umpan balik, remediasi, dan laporan MK'),
('laboran','Laboran/PLP','Kesiapan sarana, akun, perangkat lunak, dataset, log, dan dukungan praktikum'),
('baak','BAAK/Admin Data','Master data, sinkronisasi SIAKAD, kelengkapan, versi, arsip, dan audit trail'),
('student','Mahasiswa','Akses RPS, tugas, hasil CPMK pribadi, umpan balik, dan remediasi'),
('partner_examiner','Mitra/Penguji','Penilaian eksternal, umpan balik, dan verifikasi artefak yang ditugaskan')
ON DUPLICATE KEY UPDATE name=VALUES(name),description=VALUES(description);

INSERT INTO sys_users(username,email,password_hash,full_name,user_type,is_active)
VALUES('admin','admin@asibe.local','$2y$12$Lg52qoc1Wjr1v5YME7vXxuNnEqJ4ixftusZve1OXzcHhMZdxB4ddK','Administrator ASIBE','internal',1)
ON DUPLICATE KEY UPDATE full_name=VALUES(full_name),is_active=1;
SET @admin_id=(SELECT id FROM sys_users WHERE username='admin');
INSERT IGNORE INTO sys_user_roles(user_id,role_id)
SELECT @admin_id,id FROM sys_roles WHERE code='superadmin';

INSERT INTO sys_settings(setting_key,setting_value,is_public,updated_at) VALUES
('app_name','ASIBE — Aplikasi Sistem Informasi OBE',1,NOW()),
('institution_name','Sekolah Tinggi Teknologi STIKMA Internasional',1,NOW()),
('program_name','Program Studi S1 Teknik Informatika',1,NOW()),
('default_cpmk_target','70',0,NOW()),
('default_cpl_target_score','70',0,NOW()),
('default_cpl_target_percent','75',0,NOW()),
('measurement_policy','direct_evidence_only',0,NOW()),
('prevent_double_counting','1',0,NOW())
ON DUPLICATE KEY UPDATE setting_value=VALUES(setting_value),updated_at=NOW();

INSERT INTO obe_curricula(code,name,version,total_credits,effective_date,status,description,created_by)
VALUES('TI-OBE-AI-2026','Kurikulum OBE S1 Teknik Informatika Berbasis AI','0.1',144,'2026-08-01','draft',
'Draf restrukturisasi kurikulum 144 SKS dengan jalur Data dan BI berbasis AI, Rekayasa Perangkat Lunak berbasis AI, serta Ekonomi Kreatif dan Industri Digital berbasis AI.',@admin_id)
ON DUPLICATE KEY UPDATE name=VALUES(name),total_credits=VALUES(total_credits),description=VALUES(description);
SET @curr=(SELECT id FROM obe_curricula WHERE code='TI-OBE-AI-2026');

INSERT INTO obe_graduate_profiles(curriculum_id,alias_code,canonical_code,name,description,version,status,effective_date) VALUES
(@curr,'PL-01','TI-PL-01','Profesional Data dan Inteligensi Bisnis Berbasis AI','Lulusan yang mampu menganalisis kebutuhan data organisasi; mengakuisisi, mengelola, mengintegrasikan, mengolah, menganalisis, memodelkan, dan memvisualisasikan data; serta mengembangkan solusi analitik dan kecerdasan artifisial untuk menghasilkan informasi dan wawasan yang mendukung pengambilan keputusan secara akurat, aman, etis, dan bertanggung jawab.','1.0','active','2026-08-01'),
(@curr,'PL-02','TI-PL-02','Profesional Rekayasa Perangkat Lunak Berbasis AI','Lulusan yang mampu menganalisis kebutuhan pengguna, merancang arsitektur, mengembangkan, menguji, menerapkan, mengevaluasi, dan memelihara perangkat lunak yang berkualitas, aman, adaptif, dan berkelanjutan serta mampu mengintegrasikan teknologi kecerdasan artifisial sesuai kebutuhan pengguna dan organisasi.','1.0','active','2026-08-01'),
(@curr,'PL-03','TI-PL-03','Teknolog Kreatif Digital Berbasis AI','Lulusan yang mampu merancang dan mengembangkan produk, konten, media, layanan, serta pengalaman digital yang kreatif dan interaktif melalui integrasi teknologi komputasi, desain pengalaman pengguna, multimedia, analitik, dan kecerdasan artifisial dengan memperhatikan kegunaan, aksesibilitas, estetika, etika, hak kekayaan intelektual, dan kebutuhan masyarakat.','1.0','active','2026-08-01'),
(@curr,'PL-04','TI-PL-04','Wirausahawan dan Inovator Produk Digital Berbasis AI','Lulusan yang mampu mengidentifikasi permasalahan dan peluang berbasis teknologi, memvalidasi kebutuhan pengguna dan pasar, merancang serta mengembangkan produk digital berbasis AI, mengelola siklus hidup produk dan proyek, serta membangun model bisnis digital yang inovatif, berkelanjutan, beretika, dan memberikan nilai bagi masyarakat.','1.0','active','2026-08-01')
ON DUPLICATE KEY UPDATE name=VALUES(name),description=VALUES(description);

INSERT INTO obe_cpls(curriculum_id,alias_code,canonical_code,short_name,statement,domain,target_score,target_percent,critical_flag,version,status,effective_date) VALUES
(@curr,'CPL-01','TI-CPL-01','Etika, karakter, profesionalisme, dan responsible AI','Mampu menunjukkan sikap beriman dan bertakwa kepada Tuhan Yang Maha Esa, berkarakter sesuai nilai Pancasila, berintegritas, taat hukum, serta menerapkan etika akademik, etika profesi, keamanan, privasi, keberlanjutan, dan prinsip kecerdasan artifisial yang bertanggung jawab dalam pelaksanaan pekerjaan bidang informatika.','integrated',70,75,1,'1.0','active','2026-08-01'),
(@curr,'CPL-02','TI-CPL-02','Komunikasi, kolaborasi, kepemimpinan, dan pembelajaran sepanjang hayat','Mampu berkomunikasi secara efektif melalui media lisan, tulisan, visual, dan digital; bekerja sama serta menjalankan fungsi anggota maupun pemimpin dalam tim multidisipliner; mengelola diri dan pekerjaan; serta mengembangkan kompetensi secara mandiri dan berkelanjutan.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-03','TI-CPL-03','Fondasi ilmu informatika','Mampu menjelaskan dan menerapkan konsep teoretis matematika dan statistika, algoritma, pemrograman, pengelolaan data, kecerdasan artifisial, serta sistem komputasi sebagai dasar penyelesaian permasalahan informatika.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-04','TI-CPL-04','Analisis permasalahan komputasi dan kebutuhan','Mampu menganalisis permasalahan komputasi yang kompleks serta kebutuhan pengguna, organisasi, masyarakat, atau industri dengan menerapkan prinsip komputasi dan pengetahuan lintas disiplin untuk merumuskan spesifikasi dan alternatif solusi yang tepat, aman, etis, dan berkelanjutan.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-05','TI-CPL-05','Data dan Business Intelligence berbasis AI','Mampu merancang, membangun, mengintegrasikan, menganalisis, memvisualisasikan, dan mengevaluasi data serta mengembangkan solusi Business Intelligence dan kecerdasan artifisial untuk menghasilkan informasi, wawasan, prediksi, dan rekomendasi yang mendukung pengambilan keputusan secara akurat dan bertanggung jawab.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-06','TI-CPL-06','Rekayasa perangkat lunak berbasis AI','Mampu merancang, mengembangkan, menguji, menerapkan, mengintegrasikan, mengevaluasi, dan memelihara perangkat lunak multi-platform berbasis kecerdasan artifisial sesuai kebutuhan pengguna dengan memperhatikan arsitektur sistem, kualitas perangkat lunak, keamanan, aksesibilitas, serta keberlanjutan sistem.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-07','TI-CPL-07','Teknologi kreatif dan industri digital berbasis AI','Mampu merancang, mengembangkan, dan mengevaluasi produk, konten, media, serta pengalaman digital interaktif berbasis kecerdasan artifisial dengan menerapkan prinsip kreativitas, pengalaman pengguna, aksesibilitas, estetika, analitik pengguna, etika, dan hak kekayaan intelektual.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-08','TI-CPL-08','Infrastruktur, cloud, platform, dan keamanan','Mampu merancang, mengimplementasikan, mengintegrasikan, dan mengevaluasi arsitektur komputasi, jaringan, cloud, sistem terdistribusi, platform digital, serta mekanisme keamanan untuk mendukung penyelenggaraan aplikasi, data, dan layanan AI yang andal, aman, efisien, dan skalabel.','integrated',70,75,1,'1.0','active','2026-08-01'),
(@curr,'CPL-09','TI-CPL-09','Inovasi produk digital dan technopreneurship','Mampu mengidentifikasi dan memvalidasi permasalahan serta peluang pengguna dan pasar; merencanakan dan mengelola proyek; mengembangkan produk, model bisnis, dan inovasi digital berbasis AI; serta mengevaluasi nilai manfaat, risiko, kelayakan, dampak, dan keberlanjutannya.','integrated',70,75,0,'1.0','active','2026-08-01'),
(@curr,'CPL-10','TI-CPL-10','Penelitian, inovasi, dan capstone','Mampu melaksanakan kajian atau penelitian terapan bidang informatika secara logis, kritis, sistematis, dan inovatif; mengembangkan serta memvalidasi solusi komputasi; mengelola data dan bukti ilmiah; serta mengomunikasikan hasilnya dalam bentuk laporan ilmiah, artikel, presentasi, atau produk teknologi dengan menjunjung integritas akademik.','integrated',70,75,1,'1.0','active','2026-08-01')
ON DUPLICATE KEY UPDATE short_name=VALUES(short_name),statement=VALUES(statement),target_score=VALUES(target_score),target_percent=VALUES(target_percent);

INSERT INTO obe_study_materials(curriculum_id,alias_code,canonical_code,category,name,scope,source_reference,version,status) VALUES
(@curr,'BK-01','TI-BK-A-01','APTIKOM','Society, Ethics and Professionalism','Isu sosial, hukum, etika, profesionalisme, tanggung jawab, keberlanjutan, dan dampak sistem komputasi.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-02','TI-BK-A-02','APTIKOM','Security','Prinsip keamanan, ancaman, risiko, kontrol, privasi, assurance, dan praktik keamanan sistem.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-03','TI-BK-A-03','APTIKOM','Project Management','Perencanaan, ruang lingkup, jadwal, biaya, risiko, mutu, komunikasi, tim, dan tata kelola proyek.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-04','TI-BK-A-04','APTIKOM','User Experience Design','Riset pengguna, kebutuhan, arsitektur informasi, prototipe, evaluasi, aksesibilitas, dan desain pengalaman.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-05','TI-BK-A-05','APTIKOM','Software Development Fundamentals','Konsep dan praktik dasar analisis, desain, implementasi, pengujian, debugging, dokumentasi, dan version control.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-06','TI-BK-A-06','APTIKOM','Data Management','Pemodelan, penyimpanan, pengelolaan, integritas, akses, kualitas, keamanan, dan pemanfaatan data.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-07','TI-BK-A-07','APTIKOM','Parallel and Distributed Computing','Komputasi paralel dan terdistribusi, concurrency, konsistensi, skalabilitas, serta koordinasi sistem.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-08','TI-BK-A-08','APTIKOM','Network and Communication','Arsitektur jaringan, protokol, komunikasi data, layanan jaringan, konfigurasi, pemantauan, dan keamanan dasar.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-09','TI-BK-A-09','APTIKOM','Human-Computer Interaction','Prinsip interaksi, usability, aksesibilitas, evaluasi, faktor manusia, dan desain antarmuka.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-10','TI-BK-A-10','APTIKOM','Software Engineering','Proses, kebutuhan, arsitektur, desain, konstruksi, pengujian, kualitas, pemeliharaan, dan evolusi perangkat lunak.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-11','TI-BK-A-11','APTIKOM','Operating Systems','Proses, thread, penjadwalan, memori, penyimpanan, sistem berkas, I/O, proteksi, dan virtualisasi.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-12','TI-BK-A-12','APTIKOM','Algorithmic Foundations','Abstraksi masalah, strategi algoritmik, struktur diskrit, analisis solusi, kompleksitas, dan penalaran komputasional.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-13','TI-BK-A-13','APTIKOM','Foundations of Programming Languages','Paradigma, sintaks, semantik, tipe, abstraksi, runtime, dan perbandingan bahasa pemrograman.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-14','TI-BK-A-14','APTIKOM','Programming Fundamentals','Algoritma, tipe data, kontrol, fungsi, struktur data dasar, modularitas, pengujian, dan implementasi program.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-15','TI-BK-A-15','APTIKOM','Systems Fundamentals','Representasi data, sumber daya sistem, eksekusi, kinerja, abstraksi, dan keterhubungan komponen komputasi.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-16','TI-BK-A-16','APTIKOM','Architecture and Organization','Organisasi CPU, ISA, pipeline, hierarki memori, I/O, penyimpanan, dan evaluasi kinerja arsitektur.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-17','TI-BK-A-17','APTIKOM','Graphics and Interactive Techniques','Representasi grafis, transformasi, rendering, animasi, visualisasi, teknik interaktif, dan media digital.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-18','TI-BK-A-18','APTIKOM','Artificial Intelligence','Agen cerdas, pencarian, representasi pengetahuan, penalaran, pembelajaran mesin, evaluasi, dan aplikasi AI.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-19','TI-BK-A-19','APTIKOM','Specialized Platform Development','Pengembangan aplikasi pada web, mobile, cloud, embedded, game, dan platform khusus lainnya.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-20','TI-BK-A-20','APTIKOM','Mathematical and Statistical Foundations','Landasan matematika, logika, probabilitas, statistika, aljabar linear, kalkulus, optimasi, dan pengukuran.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-21','TI-BK-A-21','APTIKOM','Pengembangan Diri','Komunikasi, kolaborasi, kepemimpinan, manajemen diri, karier, refleksi, dan pembelajaran sepanjang hayat.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-22','TI-BK-A-22','APTIKOM','Metodologi','Metode ilmiah, desain penelitian, pengukuran, pengumpulan dan analisis data, validitas, pelaporan, dan integritas.','APTIKOM Versi 2.0','1.0','active'),
(@curr,'BK-P01','TI-BK-P-01','PROGRAM','Data Engineering and Data Governance','ETL/ELT, data pipeline, data warehouse/lake, kualitas data, metadata, lineage, tata kelola, dan observability.','Penciri Program Studi','1.0','active'),
(@curr,'BK-P02','TI-BK-P-02','PROGRAM','Data Analytics and AI-Based Business Intelligence','Analitik, data mining, visualisasi, dashboard, predictive analytics, decision support, dan decision intelligence.','Penciri Program Studi','1.0','active'),
(@curr,'BK-P03','TI-BK-P-03','PROGRAM','Applied AI, Generative AI, and MLOps','Machine learning, deep learning, generative AI, LLM, RAG, agent, evaluasi, deployment, monitoring, dan MLOps.','Penciri Program Studi','1.0','active'),
(@curr,'BK-P04','TI-BK-P-04','PROGRAM','Creative Computing and Digital Experience','Creative coding, multimedia, game, animasi, media interaktif, AR/VR, immersive technology, dan AI-generated content.','Penciri Program Studi','1.0','active'),
(@curr,'BK-P05','TI-BK-P-05','PROGRAM','Digital Product Management and Technopreneurship','Product discovery, validasi masalah/pasar, MVP, roadmap, metrik produk, model bisnis, startup, dan ekonomi platform.','Penciri Program Studi','1.0','active'),
(@curr,'BK-P06','TI-BK-P-06','PROGRAM','Responsible AI and Digital Governance','Etika AI, bias, fairness, transparansi, explainability, privasi, keamanan, akuntabilitas, hukum digital, HAKI, dan keberlanjutan.','Penciri Program Studi','1.0','active')
ON DUPLICATE KEY UPDATE name=VALUES(name),scope=VALUES(scope),source_reference=VALUES(source_reference);

-- Example PL-CPL relationships
INSERT IGNORE INTO obe_profile_cpl(profile_id,cpl_id,contribution,weight)
SELECT p.id,c.id,
  CASE WHEN (p.alias_code='PL-01' AND c.alias_code='CPL-05') OR
            (p.alias_code='PL-02' AND c.alias_code='CPL-06') OR
            (p.alias_code='PL-03' AND c.alias_code='CPL-07') OR
            (p.alias_code='PL-04' AND c.alias_code='CPL-09')
       THEN 'primary' ELSE 'supporting' END,
  CASE WHEN (p.alias_code='PL-01' AND c.alias_code='CPL-05') OR
            (p.alias_code='PL-02' AND c.alias_code='CPL-06') OR
            (p.alias_code='PL-03' AND c.alias_code='CPL-07') OR
            (p.alias_code='PL-04' AND c.alias_code='CPL-09')
       THEN 1.0 ELSE 0.5 END
FROM obe_graduate_profiles p CROSS JOIN obe_cpls c
WHERE p.curriculum_id=@curr AND c.curriculum_id=@curr;

-- Register canonical master codes
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'PL',alias_code,canonical_code,id,version,'active',effective_date,@admin_id FROM obe_graduate_profiles WHERE curriculum_id=@curr;
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'CPL',alias_code,canonical_code,id,version,'active',effective_date,@admin_id FROM obe_cpls WHERE curriculum_id=@curr;
INSERT IGNORE INTO obe_code_registry(entity_type,alias_code,canonical_code,entity_pk,version,status,effective_date,created_by)
SELECT 'BK',alias_code,canonical_code,id,version,'active','2026-08-01',@admin_id FROM obe_study_materials WHERE curriculum_id=@curr;

COMMIT;
