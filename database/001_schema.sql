-- ASIBE 0.1.1 - Core schema
-- Target: MySQL 5.7+/8.0, MariaDB 10.4+, utf8mb4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS sys_settings (
  setting_key VARCHAR(100) PRIMARY KEY,
  setting_value LONGTEXT NULL,
  is_public TINYINT(1) NOT NULL DEFAULT 0,
  updated_at DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_roles (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  description VARCHAR(255) NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(190) NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  full_name VARCHAR(190) NOT NULL,
  user_type ENUM('internal','lecturer','student','partner') NOT NULL DEFAULT 'internal',
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  last_login_at DATETIME NULL,
  failed_login_count INT NOT NULL DEFAULT 0,
  locked_until DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL,
  INDEX idx_users_external (external_id),
  INDEX idx_users_type_active (user_type,is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_user_roles (
  user_id BIGINT UNSIGNED NOT NULL,
  role_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY(user_id,role_id),
  CONSTRAINT fk_ur_user FOREIGN KEY(user_id) REFERENCES sys_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_ur_role FOREIGN KEY(role_id) REFERENCES sys_roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_audit_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  actor_user_id BIGINT UNSIGNED NULL,
  action VARCHAR(80) NOT NULL,
  entity_type VARCHAR(80) NOT NULL,
  entity_id VARCHAR(100) NULL,
  request_id VARCHAR(80) NULL,
  ip_address VARCHAR(45) NULL,
  user_agent VARCHAR(255) NULL,
  old_values LONGTEXT NULL,
  new_values LONGTEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_audit_entity (entity_type,entity_id),
  INDEX idx_audit_actor_date (actor_user_id,created_at),
  CONSTRAINT fk_audit_actor FOREIGN KEY(actor_user_id) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_files (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  file_code VARCHAR(100) NOT NULL UNIQUE,
  original_name VARCHAR(255) NOT NULL,
  stored_name VARCHAR(255) NOT NULL,
  storage_path VARCHAR(500) NOT NULL,
  mime_type VARCHAR(150) NULL,
  size_bytes BIGINT UNSIGNED NULL,
  sha256 CHAR(64) NULL,
  visibility ENUM('private','program','public') NOT NULL DEFAULT 'private',
  uploaded_by BIGINT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_files_sha (sha256),
  CONSTRAINT fk_file_user FOREIGN KEY(uploaded_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_api_clients (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  client_code VARCHAR(80) NOT NULL UNIQUE,
  client_name VARCHAR(150) NOT NULL,
  base_url VARCHAR(500) NOT NULL,
  auth_type ENUM('bearer','basic','oauth2_client_credentials','api_key') NOT NULL DEFAULT 'bearer',
  client_id VARCHAR(190) NULL,
  client_secret_enc LONGTEXT NULL,
  api_key_enc LONGTEXT NULL,
  verify_tls TINYINT(1) NOT NULL DEFAULT 1,
  timeout_seconds INT NOT NULL DEFAULT 30,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS sys_sync_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  source_code VARCHAR(80) NOT NULL,
  entity_type VARCHAR(80) NOT NULL,
  sync_mode ENUM('full','incremental','manual') NOT NULL DEFAULT 'incremental',
  started_at DATETIME NOT NULL,
  finished_at DATETIME NULL,
  status ENUM('running','success','partial','failed') NOT NULL DEFAULT 'running',
  received_count INT NOT NULL DEFAULT 0,
  inserted_count INT NOT NULL DEFAULT 0,
  updated_count INT NOT NULL DEFAULT 0,
  skipped_count INT NOT NULL DEFAULT 0,
  error_count INT NOT NULL DEFAULT 0,
  cursor_value VARCHAR(255) NULL,
  error_message LONGTEXT NULL,
  triggered_by BIGINT UNSIGNED NULL,
  INDEX idx_sync_source_entity (source_code,entity_type,started_at),
  CONSTRAINT fk_sync_user FOREIGN KEY(triggered_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- SIAKAD reference/cache tables
CREATE TABLE IF NOT EXISTS ref_academic_years (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL UNIQUE,
  code VARCHAR(20) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  year_start SMALLINT NOT NULL,
  term ENUM('odd','even','short') NOT NULL,
  start_date DATE NULL,
  end_date DATE NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 0,
  source_updated_at DATETIME NULL,
  synced_at DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_lecturers (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL UNIQUE,
  nidn VARCHAR(30) NULL,
  employee_no VARCHAR(50) NULL,
  full_name VARCHAR(190) NOT NULL,
  email VARCHAR(190) NULL,
  phone VARCHAR(50) NULL,
  academic_rank VARCHAR(100) NULL,
  status VARCHAR(50) NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  source_updated_at DATETIME NULL,
  synced_at DATETIME NULL,
  INDEX idx_lecturer_nidn (nidn),
  INDEX idx_lecturer_name (full_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_students (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL UNIQUE,
  student_no VARCHAR(50) NOT NULL UNIQUE,
  full_name VARCHAR(190) NOT NULL,
  email VARCHAR(190) NULL,
  cohort_year SMALLINT NULL,
  program_code VARCHAR(50) NULL,
  status VARCHAR(50) NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  source_updated_at DATETIME NULL,
  synced_at DATETIME NULL,
  INDEX idx_student_name (full_name),
  INDEX idx_student_cohort (cohort_year,status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_courses (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL UNIQUE,
  code VARCHAR(30) NOT NULL UNIQUE,
  name VARCHAR(190) NOT NULL,
  credits DECIMAL(4,1) NOT NULL DEFAULT 0,
  program_code VARCHAR(50) NULL,
  course_type VARCHAR(80) NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  source_updated_at DATETIME NULL,
  synced_at DATETIME NULL,
  INDEX idx_course_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_course_offerings (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  external_id VARCHAR(100) NULL UNIQUE,
  academic_year_id BIGINT UNSIGNED NOT NULL,
  course_id BIGINT UNSIGNED NOT NULL,
  class_code VARCHAR(50) NOT NULL,
  capacity INT NULL,
  delivery_mode VARCHAR(50) NULL,
  status ENUM('draft','open','running','closed','cancelled') NOT NULL DEFAULT 'running',
  source_updated_at DATETIME NULL,
  synced_at DATETIME NULL,
  UNIQUE KEY uq_offering (academic_year_id,course_id,class_code),
  CONSTRAINT fk_offering_year FOREIGN KEY(academic_year_id) REFERENCES ref_academic_years(id),
  CONSTRAINT fk_offering_course FOREIGN KEY(course_id) REFERENCES ref_courses(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_teaching_assignments (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  offering_id BIGINT UNSIGNED NOT NULL,
  lecturer_id BIGINT UNSIGNED NOT NULL,
  role ENUM('coordinator','lecturer','assistant','examiner') NOT NULL DEFAULT 'lecturer',
  workload_credits DECIMAL(4,1) NULL,
  UNIQUE KEY uq_teaching (offering_id,lecturer_id,role),
  CONSTRAINT fk_ta_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE CASCADE,
  CONSTRAINT fk_ta_lecturer FOREIGN KEY(lecturer_id) REFERENCES ref_lecturers(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ref_class_members (
  offering_id BIGINT UNSIGNED NOT NULL,
  student_id BIGINT UNSIGNED NOT NULL,
  enrollment_status ENUM('active','withdrawn','completed') NOT NULL DEFAULT 'active',
  final_grade VARCHAR(5) NULL,
  PRIMARY KEY(offering_id,student_id),
  CONSTRAINT fk_cm_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE CASCADE,
  CONSTRAINT fk_cm_student FOREIGN KEY(student_id) REFERENCES ref_students(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Curriculum and codification
CREATE TABLE IF NOT EXISTS obe_curricula (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(190) NOT NULL,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  total_credits DECIMAL(5,1) NOT NULL DEFAULT 144,
  effective_date DATE NULL,
  end_date DATE NULL,
  status ENUM('draft','review','approved','active','retired') NOT NULL DEFAULT 'draft',
  decree_no VARCHAR(100) NULL,
  description LONGTEXT NULL,
  created_by BIGINT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL,
  CONSTRAINT fk_curr_user FOREIGN KEY(created_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_graduate_profiles (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(30) NOT NULL,
  canonical_code VARCHAR(60) NOT NULL UNIQUE,
  name VARCHAR(190) NOT NULL,
  description LONGTEXT NOT NULL,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  effective_date DATE NULL,
  UNIQUE KEY uq_profile_alias_curr (curriculum_id,alias_code),
  CONSTRAINT fk_profile_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpls (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(30) NOT NULL,
  canonical_code VARCHAR(60) NOT NULL UNIQUE,
  short_name VARCHAR(190) NOT NULL,
  statement LONGTEXT NOT NULL,
  domain ENUM('attitude','knowledge','general_skill','specific_skill','integrated') NOT NULL DEFAULT 'integrated',
  target_score DECIMAL(5,2) NOT NULL DEFAULT 70,
  target_percent DECIMAL(5,2) NOT NULL DEFAULT 75,
  critical_flag TINYINT(1) NOT NULL DEFAULT 0,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  effective_date DATE NULL,
  UNIQUE KEY uq_cpl_alias_curr (curriculum_id,alias_code),
  CONSTRAINT fk_cpl_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_study_materials (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(30) NOT NULL,
  canonical_code VARCHAR(60) NOT NULL UNIQUE,
  category ENUM('APTIKOM','PROGRAM','INSTITUTION','NATIONAL') NOT NULL,
  name VARCHAR(190) NOT NULL,
  scope LONGTEXT NULL,
  source_reference VARCHAR(255) NULL,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  UNIQUE KEY uq_bk_alias_curr (curriculum_id,alias_code),
  CONSTRAINT fk_bk_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_profile_cpl (
  profile_id BIGINT UNSIGNED NOT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  contribution ENUM('primary','supporting') NOT NULL DEFAULT 'supporting',
  weight DECIMAL(7,4) NULL,
  PRIMARY KEY(profile_id,cpl_id),
  CONSTRAINT fk_pc_profile FOREIGN KEY(profile_id) REFERENCES obe_graduate_profiles(id) ON DELETE CASCADE,
  CONSTRAINT fk_pc_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpl_bk (
  cpl_id BIGINT UNSIGNED NOT NULL,
  bk_id BIGINT UNSIGNED NOT NULL,
  contribution ENUM('primary','supporting') NOT NULL DEFAULT 'supporting',
  weight DECIMAL(7,4) NULL,
  PRIMARY KEY(cpl_id,bk_id),
  CONSTRAINT fk_cb_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE,
  CONSTRAINT fk_cb_bk FOREIGN KEY(bk_id) REFERENCES obe_study_materials(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_tracks (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  code VARCHAR(40) NOT NULL,
  name VARCHAR(190) NOT NULL,
  description LONGTEXT NULL,
  status ENUM('active','inactive') NOT NULL DEFAULT 'active',
  UNIQUE KEY uq_track (curriculum_id,code),
  CONSTRAINT fk_track_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_curriculum_courses (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  course_id BIGINT UNSIGNED NOT NULL,
  semester_no TINYINT UNSIGNED NOT NULL,
  credits DECIMAL(4,1) NOT NULL,
  status_group ENUM('national','institution','program','track','elective','capstone','internship') NOT NULL DEFAULT 'program',
  track_id BIGINT UNSIGNED NULL,
  is_required TINYINT(1) NOT NULL DEFAULT 1,
  prerequisite_text LONGTEXT NULL,
  ir_level ENUM('I','R','M','I/R','R/M') NOT NULL DEFAULT 'I',
  sequence_no SMALLINT NOT NULL DEFAULT 0,
  UNIQUE KEY uq_curr_course (curriculum_id,course_id,semester_no),
  INDEX idx_cc_semester (curriculum_id,semester_no),
  CONSTRAINT fk_cc_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE,
  CONSTRAINT fk_cc_course FOREIGN KEY(course_id) REFERENCES ref_courses(id),
  CONSTRAINT fk_cc_track FOREIGN KEY(track_id) REFERENCES obe_tracks(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_course_cpl (
  curriculum_course_id BIGINT UNSIGNED NOT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  role ENUM('primary','supporting') NOT NULL DEFAULT 'primary',
  ir_level ENUM('I','R','M','I/R','R/M') NOT NULL,
  direct_assessment TINYINT(1) NOT NULL DEFAULT 1,
  weight DECIMAL(7,4) NULL,
  PRIMARY KEY(curriculum_course_id,cpl_id),
  CONSTRAINT fk_occ_cc FOREIGN KEY(curriculum_course_id) REFERENCES obe_curriculum_courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_occ_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_course_bk (
  curriculum_course_id BIGINT UNSIGNED NOT NULL,
  bk_id BIGINT UNSIGNED NOT NULL,
  role ENUM('primary','supporting') NOT NULL DEFAULT 'primary',
  weight DECIMAL(7,4) NULL,
  PRIMARY KEY(curriculum_course_id,bk_id),
  CONSTRAINT fk_ocb_cc FOREIGN KEY(curriculum_course_id) REFERENCES obe_curriculum_courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_ocb_bk FOREIGN KEY(bk_id) REFERENCES obe_study_materials(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_rps (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_course_id BIGINT UNSIGNED NOT NULL,
  version VARCHAR(20) NOT NULL DEFAULT '0.1',
  description LONGTEXT NULL,
  learning_methods LONGTEXT NULL,
  references_text LONGTEXT NULL,
  ai_usage_policy LONGTEXT NULL,
  status ENUM('draft','review','approved','active','retired') NOT NULL DEFAULT 'draft',
  prepared_by BIGINT UNSIGNED NULL,
  reviewed_by BIGINT UNSIGNED NULL,
  approved_by BIGINT UNSIGNED NULL,
  approved_at DATETIME NULL,
  valid_from DATE NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL,
  UNIQUE KEY uq_rps_version (curriculum_course_id,version),
  CONSTRAINT fk_rps_cc FOREIGN KEY(curriculum_course_id) REFERENCES obe_curriculum_courses(id) ON DELETE CASCADE,
  CONSTRAINT fk_rps_prepared FOREIGN KEY(prepared_by) REFERENCES sys_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_rps_reviewed FOREIGN KEY(reviewed_by) REFERENCES sys_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_rps_approved FOREIGN KEY(approved_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpmks (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  rps_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(30) NOT NULL,
  canonical_code VARCHAR(100) NOT NULL UNIQUE,
  sequence_no SMALLINT NOT NULL,
  statement LONGTEXT NOT NULL,
  taxonomy_level VARCHAR(30) NULL,
  indicator LONGTEXT NULL,
  target_score DECIMAL(5,2) NOT NULL DEFAULT 70,
  critical_flag TINYINT(1) NOT NULL DEFAULT 0,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  UNIQUE KEY uq_cpmk_rps_seq (rps_id,sequence_no),
  CONSTRAINT fk_cpmk_rps FOREIGN KEY(rps_id) REFERENCES obe_rps(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpmk_cpl (
  cpmk_id BIGINT UNSIGNED NOT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  weight DECIMAL(7,4) NOT NULL DEFAULT 1,
  direct_assessment TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY(cpmk_id,cpl_id),
  CONSTRAINT fk_cmc_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE CASCADE,
  CONSTRAINT fk_cmc_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpmk_bk (
  cpmk_id BIGINT UNSIGNED NOT NULL,
  bk_id BIGINT UNSIGNED NOT NULL,
  role ENUM('primary','supporting') NOT NULL DEFAULT 'primary',
  PRIMARY KEY(cpmk_id,bk_id),
  CONSTRAINT fk_cmb_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE CASCADE,
  CONSTRAINT fk_cmb_bk FOREIGN KEY(bk_id) REFERENCES obe_study_materials(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_sub_cpmks (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cpmk_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(30) NOT NULL,
  canonical_code VARCHAR(120) NOT NULL UNIQUE,
  sequence_no SMALLINT NOT NULL,
  week_start TINYINT UNSIGNED NULL,
  week_end TINYINT UNSIGNED NULL,
  statement LONGTEXT NOT NULL,
  indicator LONGTEXT NULL,
  learning_activity LONGTEXT NULL,
  evidence_type VARCHAR(100) NULL,
  target_score DECIMAL(5,2) NOT NULL DEFAULT 70,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  UNIQUE KEY uq_sub_cpmk_seq (cpmk_id,sequence_no),
  CONSTRAINT fk_sub_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_rps_weeks (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  rps_id BIGINT UNSIGNED NOT NULL,
  week_no TINYINT UNSIGNED NOT NULL,
  cpmk_codes VARCHAR(255) NULL,
  sub_cpmk_codes VARCHAR(255) NULL,
  expected_ability LONGTEXT NULL,
  topics LONGTEXT NULL,
  learning_method LONGTEXT NULL,
  student_activity LONGTEXT NULL,
  time_allocation VARCHAR(100) NULL,
  assessment_evidence LONGTEXT NULL,
  assessment_weight DECIMAL(6,2) NOT NULL DEFAULT 0,
  references_text LONGTEXT NULL,
  UNIQUE KEY uq_rps_week (rps_id,week_no),
  CONSTRAINT fk_week_rps FOREIGN KEY(rps_id) REFERENCES obe_rps(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_assignments (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  rps_id BIGINT UNSIGNED NOT NULL,
  assignment_code VARCHAR(100) NOT NULL UNIQUE,
  title VARCHAR(255) NOT NULL,
  assignment_type ENUM('individual','group','mixed') NOT NULL DEFAULT 'individual',
  description LONGTEXT NOT NULL,
  deliverables LONGTEXT NULL,
  instructions LONGTEXT NULL,
  criteria LONGTEXT NULL,
  weight DECIMAL(6,2) NOT NULL DEFAULT 0,
  due_week TINYINT UNSIGNED NULL,
  ai_usage_rule LONGTEXT NULL,
  CONSTRAINT fk_assignment_rps FOREIGN KEY(rps_id) REFERENCES obe_rps(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_rubrics (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  rps_id BIGINT UNSIGNED NOT NULL,
  rubric_code VARCHAR(100) NOT NULL UNIQUE,
  name VARCHAR(190) NOT NULL,
  scale_min DECIMAL(5,2) NOT NULL DEFAULT 1,
  scale_max DECIMAL(5,2) NOT NULL DEFAULT 4,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  CONSTRAINT fk_rubric_rps FOREIGN KEY(rps_id) REFERENCES obe_rps(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_rubric_dimensions (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  rubric_id BIGINT UNSIGNED NOT NULL,
  dimension_code VARCHAR(100) NOT NULL,
  name VARCHAR(190) NOT NULL,
  description LONGTEXT NULL,
  weight DECIMAL(7,4) NOT NULL DEFAULT 1,
  critical_flag TINYINT(1) NOT NULL DEFAULT 0,
  descriptors_json LONGTEXT NULL,
  UNIQUE KEY uq_rubric_dim (rubric_id,dimension_code),
  CONSTRAINT fk_rubdim_rubric FOREIGN KEY(rubric_id) REFERENCES obe_rubrics(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_assessments (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  offering_id BIGINT UNSIGNED NOT NULL,
  rps_id BIGINT UNSIGNED NOT NULL,
  assessment_code VARCHAR(100) NOT NULL UNIQUE,
  name VARCHAR(190) NOT NULL,
  assessment_type ENUM('quiz','assignment','exam','practice','project','portfolio','presentation','observation','viva','internship','capstone','thesis','survey') NOT NULL,
  direct_evidence TINYINT(1) NOT NULL DEFAULT 1,
  individual_mode ENUM('individual','group','mixed') NOT NULL DEFAULT 'individual',
  weight_course DECIMAL(6,2) NOT NULL DEFAULT 0,
  target_score DECIMAL(5,2) NOT NULL DEFAULT 70,
  rubric_id BIGINT UNSIGNED NULL,
  assessment_date DATE NULL,
  status ENUM('draft','published','scoring','moderation','final') NOT NULL DEFAULT 'draft',
  created_by BIGINT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_assess_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE CASCADE,
  CONSTRAINT fk_assess_rps FOREIGN KEY(rps_id) REFERENCES obe_rps(id),
  CONSTRAINT fk_assess_rubric FOREIGN KEY(rubric_id) REFERENCES obe_rubrics(id) ON DELETE SET NULL,
  CONSTRAINT fk_assess_user FOREIGN KEY(created_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_assessment_items (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  assessment_id BIGINT UNSIGNED NOT NULL,
  item_code VARCHAR(120) NOT NULL,
  item_type ENUM('question','rubric_dimension','artifact','observation') NOT NULL DEFAULT 'question',
  prompt_text LONGTEXT NULL,
  max_score DECIMAL(7,2) NOT NULL DEFAULT 100,
  weight DECIMAL(7,4) NOT NULL DEFAULT 1,
  critical_flag TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY uq_assess_item (assessment_id,item_code),
  CONSTRAINT fk_item_assess FOREIGN KEY(assessment_id) REFERENCES obe_assessments(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_assessment_mappings (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  assessment_item_id BIGINT UNSIGNED NOT NULL,
  sub_cpmk_id BIGINT UNSIGNED NOT NULL,
  cpmk_id BIGINT UNSIGNED NOT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  relation_id VARCHAR(100) NULL,
  weight_to_sub_cpmk DECIMAL(7,4) NOT NULL DEFAULT 1,
  weight_to_cpmk DECIMAL(7,4) NOT NULL DEFAULT 1,
  weight_to_cpl DECIMAL(7,4) NOT NULL DEFAULT 1,
  aggregation_key VARCHAR(190) NOT NULL,
  active_flag TINYINT(1) NOT NULL DEFAULT 1,
  UNIQUE KEY uq_item_mapping (assessment_item_id,sub_cpmk_id,cpmk_id,cpl_id),
  INDEX idx_mapping_cpl (cpl_id,cpmk_id,sub_cpmk_id),
  CONSTRAINT fk_map_item FOREIGN KEY(assessment_item_id) REFERENCES obe_assessment_items(id) ON DELETE CASCADE,
  CONSTRAINT fk_map_sub FOREIGN KEY(sub_cpmk_id) REFERENCES obe_sub_cpmks(id) ON DELETE CASCADE,
  CONSTRAINT fk_map_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE CASCADE,
  CONSTRAINT fk_map_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_student_scores (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  assessment_item_id BIGINT UNSIGNED NOT NULL,
  student_id BIGINT UNSIGNED NOT NULL,
  score_raw DECIMAL(9,3) NULL,
  score_100 DECIMAL(7,3) NULL,
  is_valid TINYINT(1) NOT NULL DEFAULT 1,
  invalid_reason VARCHAR(255) NULL,
  scorer_user_id BIGINT UNSIGNED NULL,
  scored_at DATETIME NULL,
  moderation_status ENUM('not_required','pending','accepted','adjusted','rejected') NOT NULL DEFAULT 'pending',
  moderated_score_100 DECIMAL(7,3) NULL,
  final_score_100 DECIMAL(7,3) NULL,
  feedback LONGTEXT NULL,
  UNIQUE KEY uq_score_student_item (assessment_item_id,student_id),
  INDEX idx_score_student (student_id),
  CONSTRAINT fk_score_item FOREIGN KEY(assessment_item_id) REFERENCES obe_assessment_items(id) ON DELETE CASCADE,
  CONSTRAINT fk_score_student FOREIGN KEY(student_id) REFERENCES ref_students(id) ON DELETE CASCADE,
  CONSTRAINT fk_score_user FOREIGN KEY(scorer_user_id) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_evidences (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  evidence_code VARCHAR(120) NOT NULL UNIQUE,
  assessment_id BIGINT UNSIGNED NOT NULL,
  student_id BIGINT UNSIGNED NULL,
  group_code VARCHAR(80) NULL,
  file_id BIGINT UNSIGNED NULL,
  external_url VARCHAR(500) NULL,
  evidence_type VARCHAR(80) NOT NULL,
  description LONGTEXT NULL,
  authenticity_status ENUM('pending','verified','questioned','invalid') NOT NULL DEFAULT 'pending',
  verified_by BIGINT UNSIGNED NULL,
  verified_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_evd_assess FOREIGN KEY(assessment_id) REFERENCES obe_assessments(id) ON DELETE CASCADE,
  CONSTRAINT fk_evd_student FOREIGN KEY(student_id) REFERENCES ref_students(id) ON DELETE SET NULL,
  CONSTRAINT fk_evd_file FOREIGN KEY(file_id) REFERENCES sys_files(id) ON DELETE SET NULL,
  CONSTRAINT fk_evd_verify FOREIGN KEY(verified_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_moderations (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  assessment_id BIGINT UNSIGNED NOT NULL,
  moderation_code VARCHAR(100) NOT NULL UNIQUE,
  moderation_type ENUM('pre_assessment','post_assessment','cross_class','appeal') NOT NULL,
  sample_method VARCHAR(190) NULL,
  sample_size INT NULL,
  findings LONGTEXT NULL,
  decision ENUM('accepted','revision_required','score_adjustment','reassessment') NOT NULL,
  adjustment_rule LONGTEXT NULL,
  moderator_user_id BIGINT UNSIGNED NULL,
  meeting_date DATE NULL,
  minutes_file_id BIGINT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_mod_assess FOREIGN KEY(assessment_id) REFERENCES obe_assessments(id) ON DELETE CASCADE,
  CONSTRAINT fk_mod_user FOREIGN KEY(moderator_user_id) REFERENCES sys_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_mod_file FOREIGN KEY(minutes_file_id) REFERENCES sys_files(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpmk_results (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  offering_id BIGINT UNSIGNED NOT NULL,
  student_id BIGINT UNSIGNED NOT NULL,
  cpmk_id BIGINT UNSIGNED NOT NULL,
  score DECIMAL(7,3) NULL,
  target_score DECIMAL(5,2) NOT NULL,
  attained TINYINT(1) NOT NULL DEFAULT 0,
  evidence_count INT NOT NULL DEFAULT 0,
  calculation_version VARCHAR(30) NOT NULL,
  calculated_at DATETIME NOT NULL,
  UNIQUE KEY uq_cpmk_result (offering_id,student_id,cpmk_id,calculation_version),
  INDEX idx_cpmk_result_attain (cpmk_id,attained),
  CONSTRAINT fk_cr_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE CASCADE,
  CONSTRAINT fk_cr_student FOREIGN KEY(student_id) REFERENCES ref_students(id) ON DELETE CASCADE,
  CONSTRAINT fk_cr_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_course_cpl_results (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  offering_id BIGINT UNSIGNED NOT NULL,
  student_id BIGINT UNSIGNED NOT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  score DECIMAL(7,3) NULL,
  target_score DECIMAL(5,2) NOT NULL,
  attained TINYINT(1) NOT NULL DEFAULT 0,
  ir_level VARCHAR(5) NOT NULL,
  evidence_count INT NOT NULL DEFAULT 0,
  calculation_version VARCHAR(30) NOT NULL,
  calculated_at DATETIME NOT NULL,
  UNIQUE KEY uq_course_cpl_result (offering_id,student_id,cpl_id,calculation_version),
  CONSTRAINT fk_ccr_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE CASCADE,
  CONSTRAINT fk_ccr_student FOREIGN KEY(student_id) REFERENCES ref_students(id) ON DELETE CASCADE,
  CONSTRAINT fk_ccr_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cpl_results (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  academic_year_id BIGINT UNSIGNED NOT NULL,
  cohort_year SMALLINT NULL,
  cpl_id BIGINT UNSIGNED NOT NULL,
  average_score DECIMAL(7,3) NULL,
  median_score DECIMAL(7,3) NULL,
  target_score DECIMAL(5,2) NOT NULL,
  attained_students INT NOT NULL DEFAULT 0,
  valid_students INT NOT NULL DEFAULT 0,
  attainment_percent DECIMAL(7,3) NULL,
  target_percent DECIMAL(5,2) NOT NULL,
  status ENUM('achieved','attention','action_required','insufficient_data') NOT NULL DEFAULT 'insufficient_data',
  calculation_version VARCHAR(30) NOT NULL,
  calculated_at DATETIME NOT NULL,
  approved_by BIGINT UNSIGNED NULL,
  approved_at DATETIME NULL,
  UNIQUE KEY uq_program_cpl (curriculum_id,academic_year_id,cohort_year,cpl_id,calculation_version),
  CONSTRAINT fk_pr_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE,
  CONSTRAINT fk_pr_year FOREIGN KEY(academic_year_id) REFERENCES ref_academic_years(id),
  CONSTRAINT fk_pr_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE CASCADE,
  CONSTRAINT fk_pr_approve FOREIGN KEY(approved_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cqi_actions (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  action_code VARCHAR(100) NOT NULL UNIQUE,
  curriculum_id BIGINT UNSIGNED NOT NULL,
  academic_year_id BIGINT UNSIGNED NULL,
  cpl_id BIGINT UNSIGNED NULL,
  cpmk_id BIGINT UNSIGNED NULL,
  offering_id BIGINT UNSIGNED NULL,
  source_type ENUM('cpl','cpmk','course','assessment','audit','stakeholder','infrastructure') NOT NULL,
  problem_statement LONGTEXT NOT NULL,
  root_cause LONGTEXT NULL,
  action_plan LONGTEXT NOT NULL,
  success_indicator LONGTEXT NOT NULL,
  baseline_value VARCHAR(100) NULL,
  target_value VARCHAR(100) NULL,
  pic_user_id BIGINT UNSIGNED NULL,
  start_date DATE NULL,
  due_date DATE NULL,
  priority ENUM('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  status ENUM('draft','approved','in_progress','verification','effective','not_effective','closed','cancelled') NOT NULL DEFAULT 'draft',
  approval_by BIGINT UNSIGNED NULL,
  approval_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL,
  CONSTRAINT fk_cqi_curr FOREIGN KEY(curriculum_id) REFERENCES obe_curricula(id) ON DELETE CASCADE,
  CONSTRAINT fk_cqi_year FOREIGN KEY(academic_year_id) REFERENCES ref_academic_years(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqi_cpl FOREIGN KEY(cpl_id) REFERENCES obe_cpls(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqi_cpmk FOREIGN KEY(cpmk_id) REFERENCES obe_cpmks(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqi_offering FOREIGN KEY(offering_id) REFERENCES ref_course_offerings(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqi_pic FOREIGN KEY(pic_user_id) REFERENCES sys_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqi_approval FOREIGN KEY(approval_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_cqi_updates (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cqi_action_id BIGINT UNSIGNED NOT NULL,
  progress_percent DECIMAL(5,2) NOT NULL DEFAULT 0,
  update_note LONGTEXT NOT NULL,
  evidence_file_id BIGINT UNSIGNED NULL,
  metric_value VARCHAR(100) NULL,
  effectiveness_status ENUM('not_checked','effective','partially_effective','not_effective') NOT NULL DEFAULT 'not_checked',
  updated_by BIGINT UNSIGNED NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cqiu_action FOREIGN KEY(cqi_action_id) REFERENCES obe_cqi_actions(id) ON DELETE CASCADE,
  CONSTRAINT fk_cqiu_file FOREIGN KEY(evidence_file_id) REFERENCES sys_files(id) ON DELETE SET NULL,
  CONSTRAINT fk_cqiu_user FOREIGN KEY(updated_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_code_registry (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  entity_type VARCHAR(50) NOT NULL,
  alias_code VARCHAR(100) NULL,
  canonical_code VARCHAR(150) NOT NULL UNIQUE,
  entity_pk BIGINT UNSIGNED NULL,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('reserved','active','deprecated','retired') NOT NULL DEFAULT 'active',
  effective_date DATE NULL,
  end_date DATE NULL,
  decree_no VARCHAR(100) NULL,
  checksum CHAR(64) NULL,
  created_by BIGINT UNSIGNED NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_registry_entity (entity_type,entity_pk),
  CONSTRAINT fk_registry_user FOREIGN KEY(created_by) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_code_aliases (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  registry_id BIGINT UNSIGNED NOT NULL,
  alias_code VARCHAR(150) NOT NULL,
  alias_type ENUM('legacy','display','external','temporary') NOT NULL DEFAULT 'display',
  source VARCHAR(190) NULL,
  valid_from DATE NULL,
  valid_until DATE NULL,
  UNIQUE KEY uq_alias_code_type (alias_code,alias_type),
  CONSTRAINT fk_alias_registry FOREIGN KEY(registry_id) REFERENCES obe_code_registry(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_relation_registry (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  relation_code VARCHAR(100) NOT NULL UNIQUE,
  relation_type VARCHAR(80) NOT NULL,
  source_code VARCHAR(150) NOT NULL,
  target_code VARCHAR(150) NOT NULL,
  weight DECIMAL(7,4) NULL,
  ir_level VARCHAR(5) NULL,
  direct_flag TINYINT(1) NOT NULL DEFAULT 0,
  version VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('draft','active','retired') NOT NULL DEFAULT 'active',
  effective_date DATE NULL,
  metadata_json LONGTEXT NULL,
  UNIQUE KEY uq_relation_active (relation_type,source_code,target_code,version),
  INDEX idx_relation_source (source_code),
  INDEX idx_relation_target (target_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS obe_approvals (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  document_type VARCHAR(80) NOT NULL,
  document_id BIGINT UNSIGNED NOT NULL,
  document_version VARCHAR(20) NOT NULL,
  step_no SMALLINT NOT NULL,
  step_name VARCHAR(100) NOT NULL,
  assigned_role VARCHAR(50) NULL,
  assigned_user_id BIGINT UNSIGNED NULL,
  decision ENUM('pending','approved','revision','rejected') NOT NULL DEFAULT 'pending',
  note LONGTEXT NULL,
  decided_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_approval_step (document_type,document_id,document_version,step_no),
  CONSTRAINT fk_approval_user FOREIGN KEY(assigned_user_id) REFERENCES sys_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS=1;
