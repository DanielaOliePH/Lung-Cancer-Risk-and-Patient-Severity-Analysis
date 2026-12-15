-- LUNG CANCER RISK & PATIENT SEVERITY ANALYSIS
-- ============================================================================

-- 1. TABLE SCHEMA CREATION
DROP TABLE IF EXISTS cancer_patients;

CREATE TABLE cancer_patients (
    patient_id VARCHAR(20) PRIMARY KEY,
    age INT NOT NULL,
    age_group VARCHAR(15) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    air_pollution INT,
    alcohol_use INT,
    dust_allergy INT,
    occupational_hazards INT,
    genetic_risk INT,
    chronic_lung_disease INT,
    balanced_diet INT,
    obesity INT,
    smoking INT,
    passive_smoker INT,
    chest_pain INT,
    coughing_of_blood INT,
    fatigue INT,
    weight_loss INT,
    shortness_of_breath INT,
    wheezing INT,
    swallowing_difficulty INT,
    clubbing_of_finger_nails INT,
    frequent_cold INT,
    dry_cough INT,
    snoring INT,
    level VARCHAR(15) NOT NULL
);

TRUNCATE TABLE cancer_patients;
2. TOTAL PATIENT COUNT & SEVERITY LEVEL DISTRIBUTION
SELECT 
    COUNT(*) AS total_patients
FROM cancer_patients;

SELECT 
    level AS severity_level,
    COUNT(*) AS patient_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage_of_total
FROM cancer_patients
GROUP BY level
ORDER BY 
    CASE level 
        WHEN 'Low' THEN 1 
        WHEN 'Medium' THEN 2 
        WHEN 'High' THEN 3 
    END;
-- 3. SEVERITY BREAKDOWN BY AGE_GROUP & GENDER (USING WINDOW FUNCTIONS)
-- Breakdown by Age Group
SELECT 
    age_group,
    level AS severity_level,
    COUNT(*) AS patient_count,
    SUM(COUNT(*)) OVER (PARTITION BY age_group) AS total_in_age_group,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY age_group), 2) AS pct_within_age_group
FROM cancer_patients
GROUP BY age_group, level
ORDER BY age_group, severity_level;

-- Breakdown by Gender
SELECT 
    gender,
    level AS severity_level,
    COUNT(*) AS patient_count,
    SUM(COUNT(*)) OVER (PARTITION BY gender) AS total_in_gender,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY gender), 2) AS pct_within_gender
FROM cancer_patients
GROUP BY gender, level
ORDER BY gender, severity_level;
4. AVERAGE LIFESTYLE & ENVIRONMENTAL RISK SCORES ACROSS SEVERITY LEVELS
SELECT 
    level AS severity_level,
    ROUND(AVG(air_pollution), 2) AS avg_air_pollution,
    ROUND(AVG(smoking), 2) AS avg_smoking,
    ROUND(AVG(passive_smoker), 2) AS avg_passive_smoker,
    ROUND(AVG(alcohol_use), 2) AS avg_alcohol_use,
    ROUND(AVG(obesity), 2) AS avg_obesity,
    ROUND(AVG(occupational_hazards), 2) AS avg_occupational_hazards
FROM cancer_patients
GROUP BY level
ORDER BY 
    CASE level 
        WHEN 'Low' THEN 1 
        WHEN 'Medium' THEN 2 
        WHEN 'High' THEN 3 
    END;
	-- 5. TOP CLINICAL SYMPTOMS AMONG HIGH SEVERITY PATIENTS
WITH high_severity_symptoms AS (
    SELECT 'Coughing of Blood' AS symptom, ROUND(AVG(coughing_of_blood), 2) AS avg_score
    FROM cancer_patients WHERE level = 'High'
    UNION ALL
    SELECT 'Chest Pain', ROUND(AVG(chest_pain), 2)
    FROM cancer_patients WHERE level = 'High'
    UNION ALL
    SELECT 'Fatigue', ROUND(AVG(fatigue), 2)
    FROM cancer_patients WHERE level = 'High'
    UNION ALL
    SELECT 'Shortness of Breath', ROUND(AVG(shortness_of_breath), 2)
    FROM cancer_patients WHERE level = 'High'
    UNION ALL
    SELECT 'Weight Loss', ROUND(AVG(weight_loss), 2)
    FROM cancer_patients WHERE level = 'High'
)
SELECT 
    symptom,
    avg_score,
    RANK() OVER (ORDER BY avg_score DESC) AS severity_rank
FROM high_severity_symptoms;
-- 6. ADDITIONAL CLINICAL & DEMOGRAPHIC INSIGHTS
-- A. Passive vs. Active Smoking Impact on High Severity Cases
SELECT 
    CASE 
        WHEN smoking >= 6 AND passive_smoker >= 6 THEN 'High Active & Passive'
        WHEN smoking >= 6 AND passive_smoker < 6 THEN 'High Active Only'
        WHEN smoking < 6 AND passive_smoker >= 6 THEN 'High Passive Only'
        ELSE 'Low/Moderate Exposure'
    END AS smoking_profile,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN level = 'High' THEN 1 ELSE 0 END) AS high_severity_cases,
    ROUND(SUM(CASE WHEN level = 'High' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS high_severity_rate_pct
FROM cancer_patients
GROUP BY 1
ORDER BY high_severity_rate_pct DESC;

-- B. Genetic Risk & Chronic Lung Disease Compounding Effect
SELECT 
    level AS severity_level,
    ROUND(AVG(genetic_risk), 2) AS avg_genetic_risk,
    ROUND(AVG(chronic_lung_disease), 2) AS avg_chronic_lung_disease,
    ROUND(AVG(balanced_diet), 2) AS avg_balanced_diet
FROM cancer_patients
GROUP BY level
ORDER BY avg_genetic_risk DESC;

