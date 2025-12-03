-- EXO1
INSERT INTO patients (first_name, last_name, gender, date_of_birth, phone_number, email, address)
VALUES ('Alex', 'Johnson', 'Male', '1990-07-15', '1234567890', NULL, NULL);

-- EXO2
SELECT department_name, location 
FROM departments;

-- EXO3
SELECT * 
FROM patients 
ORDER BY date_of_birth ASC;

-- EXO4
SELECT DISTINCT gender FROM patients;

-- EXO5
SELECT * FROM doctors LIMIT 3;

-- EXO6
SELECT * FROM patients 
WHERE date_of_birth > '2000-12-31';

-- EXO7
SELECT * 
FROM doctors 
JOIN departments ON doctors.department_id = departments.department_id
WHERE departments.department_name IN ('Cardiology', 'Neurology');

-- EXO8
SELECT * 
FROM admissions 
WHERE admission_date BETWEEN '2024-12-01' AND '2024-12-07';

-- EXO9
select *,
    case
        when TIMESTAMPDIFF(
            YEAR,
            date_of_birth,
            CURDATE()
        ) < 18 then "Enfant"
        when TIMESTAMPDIFF(
            YEAR,
            date_of_birth,
            CURDATE()
        ) > 18
        and TIMESTAMPDIFF(
            YEAR,
            date_of_birth,
            CURDATE()
        ) < 60 then "Adulte"
        when TIMESTAMPDIFF(
            YEAR,
            date_of_birth,
            CURDATE()
        ) > 60 then "Senior"
    end as categories
from patients


--EXO10
SELECT COUNT(*) AS total_appointments 
FROM appointments;

-- EXO11
SELECT 
    dep.department_name,
    COUNT(d.doctor_id) AS nombre_medecins
FROM departments AS dep
JOIN doctors d ON dep.department_id = d.department_id
GROUP BY dep.department_id, dep.department_name;

--EXO12
SELECT AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) AS age_moyen
FROM patients;

--EXO13
SELECT 
    MAX(CONCAT(appointment_date, ' ', appointment_time)) AS dernier_rendez_vous,
    appointment_date,
    appointment_time
FROM appointments
GROUP BY appointment_date, appointment_time
ORDER BY appointment_date DESC, appointment_time DESC
LIMIT 1;

--EXO14
SELECT r.room_number, COUNT(a.admission_id) AS total_admissions
FROM rooms AS r
JOIN admissions AS a ON r.room_id = a.room_id
GROUP BY r.room_id, r.room_number;

--EXO15
SELECT * 
FROM patients 
WHERE email IS NULL OR email = '';

--EXO16
SELECT 
    a.appointment_id,
    a.appointment_date,
    a.appointment_time,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    a.reason
FROM appointments AS a
JOIN patients AS p ON a.patient_id = p.patient_id
JOIN doctors AS d ON a.doctor_id = d.doctor_id;

--EXO17
DELETE FROM appointments 
WHERE appointment_date < '2024-01-01';

--EXO18
UPDATE departments
SET department_name = 'Cancer Treatment'
WHERE department_name = 'Oncology'

--EXO19
SELECT gender, COUNT(*) AS nombre_patients
FROM patients
GROUP BY gender
HAVING COUNT(*) >= 2;

--EXO20
CREATE VIEW Admissions_actives AS
SELECT 
    a.admission_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    r.room_number,
    a.admission_date,
    a.discharge_date
FROM admissions AS a
JOIN patients AS p ON a.patient_id = p.patient_id
JOIN rooms AS r ON a.room_id = r.room_id
WHERE a.discharge_date IS NULL OR a.discharge_date > CURDATE();


-- ==========================================BONUS=======================================================
--bonus1
SELECT DISTINCT
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    dep.department_name
FROM patients AS p
JOIN appointments AS app ON p.patient_id = app.patient_id
JOIN doctors AS d ON app.doctor_id = d.doctor_id
JOIN departments AS dep ON d.department_id = dep.department_id
ORDER BY patient_name, doctor_name;


--bonus2
SELECT 
    app.appointment_id,
    app.appointment_date,
    app.appointment_time,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    dep.department_name,
    dep.location,
    app.reason
FROM appointments app
JOIN patients p ON app.patient_id = p.patient_id
JOIN doctors d ON app.doctor_id = d.doctor_id
JOIN departments dep ON d.department_id = dep.department_id
ORDER BY app.appointment_date DESC, app.appointment_time DESC; 