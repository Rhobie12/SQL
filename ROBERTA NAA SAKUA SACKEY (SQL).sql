-- 1. Patients diagnosed with cancer and treatment cost in descending order --
SELECT p.patient_id, p.first_name,p.last_name, d.diagnosis, d.treatment_cost
FROM patient_information AS p
LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
WHERE d.diagnosis = "Cancer" 
ORDER BY d.treatment_cost DESC;

-- 2. Count of diagnosis per department --
SELECT department, COUNT(diagnosis)
FROM diagnosis_information
GROUP BY department;

-- 3. Departments with average treatment cost > 3000
 SELECT department, ROUND(AVG(treatment_cost), 2) AS average_cost
 FROM diagnosis_information
 GROUP BY department
 HAVING AVG(treatment_cost) > 3000; 
 
 -- 4. Patients who had more than 3 diagnosis --
 SELECT p.patient_id, p.first_name, p.last_name, COUNT(d.diagnosis)
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 GROUP BY p.patient_id,  p.first_name, p.last_name
 HAVING COUNT(d.diagnosis) > 3;
 
 -- 5. Patients whose patient_id exists in the diagnosis table for the Neurology department --
 SELECT d.patient_id, p.first_name, p.last_name, d.diagnosis,d.department
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 WHERE department = "Neurology";
 
 -- 6. A column that categorizes treatment_cost --
 SELECT diagnosis, treatment_cost,
	CASE 
		WHEN treatment_cost < 1000 THEN 'Low'
        WHEN treatment_cost BETWEEN 1000 AND 3000 THEN 'Medium'
        WHEN treatment_cost > 3000 THEN "High"
	END AS treatment_category
FROM diagnosis_information;

-- 7. Patient names and their most recent diagnosis --
 SELECT p.first_name, p.last_name, d.diagnosis, d.diagnosis_date
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 WHERE d.diagnosis_date = (SELECT MAX(dd.diagnosis_date) 
 FROM diagnosis_information AS dd
 WHERE dd.patient_id = p.patient_id); 
 
-- 8. The average cost of treatment per severity level --
 SELECT severity AS severity_level, ROUND(AVG(treatment_cost), 2) AS avg_treatment_cost
 FROM diagnosis_information
 GROUP BY severity_level;
 
 -- 9. All patients and the number of times they've been diagnosed --
 SELECT p.patient_id, p.first_name, p.last_name, COUNT(d.diagnosis) AS total_diagnosis 
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 GROUP BY p.patient_id, p.first_name, p.last_name;
 
 -- 10. Patients who have never been diagnosed --
 SELECT p.patient_id, p.first_name, p.last_name
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 WHERE d.diagnosis IS NULL;
 
 
 
