-- ASIBE reporting views and calculation procedures
SET NAMES utf8mb4;

DROP VIEW IF EXISTS vw_obe_curriculum_traceability;
CREATE VIEW vw_obe_curriculum_traceability AS
SELECT cur.code AS curriculum_code, p.canonical_code AS profile_code, p.name AS profile_name,
       c.canonical_code AS cpl_code, c.short_name AS cpl_name,
       b.canonical_code AS bk_code, b.name AS bk_name,
       rc.code AS course_code, rc.name AS course_name, cc.semester_no, cc.ir_level,
       m.canonical_code AS cpmk_code, m.statement AS cpmk_statement,
       s.canonical_code AS sub_cpmk_code, s.statement AS sub_cpmk_statement
FROM obe_curricula cur
LEFT JOIN obe_graduate_profiles p ON p.curriculum_id=cur.id
LEFT JOIN obe_profile_cpl pc ON pc.profile_id=p.id
LEFT JOIN obe_cpls c ON c.id=pc.cpl_id
LEFT JOIN obe_cpl_bk cb ON cb.cpl_id=c.id
LEFT JOIN obe_study_materials b ON b.id=cb.bk_id
LEFT JOIN obe_course_cpl occ ON occ.cpl_id=c.id
LEFT JOIN obe_curriculum_courses cc ON cc.id=occ.curriculum_course_id
LEFT JOIN ref_courses rc ON rc.id=cc.course_id
LEFT JOIN obe_rps r ON r.curriculum_course_id=cc.id AND r.status IN('active','approved')
LEFT JOIN obe_cpmks m ON m.rps_id=r.id
LEFT JOIN obe_cpmk_cpl mc ON mc.cpmk_id=m.id AND mc.cpl_id=c.id
LEFT JOIN obe_sub_cpmks s ON s.cpmk_id=m.id
WHERE cur.status IN('draft','review','approved','active');

DROP VIEW IF EXISTS vw_obe_assessment_traceability;
CREATE VIEW vw_obe_assessment_traceability AS
SELECT ay.code AS academic_year, rc.code AS course_code, rc.name AS course_name, o.class_code,
       a.assessment_code, a.name AS assessment_name, i.item_code,
       s.canonical_code AS sub_cpmk_code, m.canonical_code AS cpmk_code, c.canonical_code AS cpl_code,
       am.aggregation_key, am.weight_to_sub_cpmk, am.weight_to_cpmk, am.weight_to_cpl,
       a.direct_evidence, a.status AS assessment_status
FROM obe_assessment_mappings am
JOIN obe_assessment_items i ON i.id=am.assessment_item_id
JOIN obe_assessments a ON a.id=i.assessment_id
JOIN ref_course_offerings o ON o.id=a.offering_id
JOIN ref_academic_years ay ON ay.id=o.academic_year_id
JOIN ref_courses rc ON rc.id=o.course_id
JOIN obe_sub_cpmks s ON s.id=am.sub_cpmk_id
JOIN obe_cpmks m ON m.id=am.cpmk_id
JOIN obe_cpls c ON c.id=am.cpl_id
WHERE am.active_flag=1;

DROP VIEW IF EXISTS vw_obe_cpl_dashboard;
CREATE VIEW vw_obe_cpl_dashboard AS
SELECT r.id, cur.code AS curriculum_code, ay.code AS academic_year, r.cohort_year,
       c.canonical_code AS cpl_code, c.alias_code, c.short_name,
       r.average_score, r.median_score, r.target_score,
       r.attained_students, r.valid_students, r.attainment_percent, r.target_percent,
       r.status, r.calculation_version, r.calculated_at
FROM obe_cpl_results r
JOIN obe_curricula cur ON cur.id=r.curriculum_id
JOIN ref_academic_years ay ON ay.id=r.academic_year_id
JOIN obe_cpls c ON c.id=r.cpl_id;

DROP VIEW IF EXISTS vw_obe_cqi_monitoring;
CREATE VIEW vw_obe_cqi_monitoring AS
SELECT q.action_code, c.canonical_code AS cpl_code, m.canonical_code AS cpmk_code,
       q.problem_statement, q.root_cause, q.action_plan, q.success_indicator,
       q.baseline_value, q.target_value, q.priority, q.status, q.start_date, q.due_date,
       u.full_name AS pic_name,
       COALESCE(MAX(up.progress_percent),0) AS latest_progress,
       MAX(up.updated_at) AS last_update
FROM obe_cqi_actions q
LEFT JOIN obe_cpls c ON c.id=q.cpl_id
LEFT JOIN obe_cpmks m ON m.id=q.cpmk_id
LEFT JOIN sys_users u ON u.id=q.pic_user_id
LEFT JOIN obe_cqi_updates up ON up.cqi_action_id=q.id
GROUP BY q.id,c.canonical_code,m.canonical_code,u.full_name;

DELIMITER $$
DROP PROCEDURE IF EXISTS sp_recalculate_offering_cpmk$$
CREATE PROCEDURE sp_recalculate_offering_cpmk(IN p_offering_id BIGINT UNSIGNED, IN p_version VARCHAR(30))
BEGIN
  DELETE FROM obe_cpmk_results WHERE offering_id=p_offering_id AND calculation_version=p_version;

  INSERT INTO obe_cpmk_results(offering_id,student_id,cpmk_id,score,target_score,attained,evidence_count,calculation_version,calculated_at)
  SELECT p_offering_id, x.student_id, x.cpmk_id,
         SUM(x.final_score * x.map_weight) / NULLIF(SUM(x.map_weight),0) AS cpmk_score,
         m.target_score,
         CASE WHEN SUM(x.final_score*x.map_weight)/NULLIF(SUM(x.map_weight),0) >= m.target_score THEN 1 ELSE 0 END,
         COUNT(DISTINCT x.assessment_item_id), p_version, NOW()
  FROM (
    SELECT DISTINCT sc.student_id, sc.assessment_item_id, am.cpmk_id,
           COALESCE(sc.final_score_100,sc.moderated_score_100,sc.score_100) AS final_score,
           am.weight_to_cpmk AS map_weight
    FROM obe_student_scores sc
    JOIN obe_assessment_items ai ON ai.id=sc.assessment_item_id
    JOIN obe_assessments a ON a.id=ai.assessment_id
    JOIN obe_assessment_mappings am ON am.assessment_item_id=ai.id AND am.active_flag=1
    WHERE a.offering_id=p_offering_id AND a.direct_evidence=1 AND sc.is_valid=1
  ) x
  JOIN obe_cpmks m ON m.id=x.cpmk_id
  GROUP BY x.student_id,x.cpmk_id,m.target_score;
END$$

DROP PROCEDURE IF EXISTS sp_recalculate_offering_cpl$$
CREATE PROCEDURE sp_recalculate_offering_cpl(IN p_offering_id BIGINT UNSIGNED, IN p_version VARCHAR(30))
BEGIN
  DELETE FROM obe_course_cpl_results WHERE offering_id=p_offering_id AND calculation_version=p_version;

  INSERT INTO obe_course_cpl_results(offering_id,student_id,cpl_id,score,target_score,attained,ir_level,evidence_count,calculation_version,calculated_at)
  SELECT r.offering_id,r.student_id,mc.cpl_id,
         SUM(r.score*mc.weight)/NULLIF(SUM(mc.weight),0),
         c.target_score,
         CASE WHEN SUM(r.score*mc.weight)/NULLIF(SUM(mc.weight),0)>=c.target_score THEN 1 ELSE 0 END,
         COALESCE(occ.ir_level,'I'),SUM(r.evidence_count),p_version,NOW()
  FROM obe_cpmk_results r
  JOIN obe_cpmk_cpl mc ON mc.cpmk_id=r.cpmk_id AND mc.direct_assessment=1
  JOIN obe_cpls c ON c.id=mc.cpl_id
  JOIN ref_course_offerings o ON o.id=r.offering_id
  JOIN obe_curriculum_courses cc ON cc.course_id=o.course_id
  LEFT JOIN obe_course_cpl occ ON occ.curriculum_course_id=cc.id AND occ.cpl_id=mc.cpl_id
  WHERE r.offering_id=p_offering_id AND r.calculation_version=p_version
  GROUP BY r.offering_id,r.student_id,mc.cpl_id,c.target_score,occ.ir_level;
END$$

DROP PROCEDURE IF EXISTS sp_recalculate_offering_all$$
CREATE PROCEDURE sp_recalculate_offering_all(IN p_offering_id BIGINT UNSIGNED, IN p_version VARCHAR(30))
BEGIN
  CALL sp_recalculate_offering_cpmk(p_offering_id,p_version);
  CALL sp_recalculate_offering_cpl(p_offering_id,p_version);
END$$
DELIMITER ;
