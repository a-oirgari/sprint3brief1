INSERT INTO departments (department_name, location) VALUES
('Cardiology', 'Building A, Floor 2'),
('Neurology', 'Building B, Floor 1'),
('Pediatrics', 'Building C, Floor 3'),
('Emergency', 'Building A, Ground Floor');


INSERT INTO doctors (first_name, last_name, specialization, phone_number, email, department_id) VALUES
('John', 'Smith', 'Cardiologist', '555-1111', 'jsmith@hospital.com', 1),
('Emily', 'Brown', 'Neurologist', '555-2222', 'ebrown@hospital.com', 2),
('Michael', 'Clark', 'Pediatrician', '555-3333', 'mclark@hospital.com', 3),
('Sarah', 'Johnson', 'Emergency Medicine', '555-4444', 'sjohnson@hospital.com', 4);


INSERT INTO rooms (room_number, room_type, availability) VALUES
('101A', 'General', 1),
('202B', 'Private', 1),
('303C', 'ICU', 0),
('404D', 'General', 1);


INSERT INTO medications (medication_name, dosage) VALUES
('Paracetamol', '500mg'),
('Amoxicillin', '250mg'),
('Ibuprofen', '200mg'),
('Metformin', '850mg');


INSERT INTO patients (first_name, last_name, gender, date_of_birth, phone_number, email, address) VALUES
('Alice', 'Martin', 'Female', '1990-05-12', '555-9876', 'alice.martin@mail.com', '12 Main Street'),
('Robert', 'Dupont', 'Male', '1985-02-20', '555-1234', 'robert.dupont@mail.com', '45 Elm Road'),
('Chloe', 'Bernard', 'Female', '2001-11-03', '555-5678', 'chloe.bernard@mail.com', '78 Oak Avenue'),
('Lucas', 'Moreau', 'Male', '1995-08-27', '555-7777', 'lucas.moreau@mail.com', '9 River Street');


INSERT INTO staff (first_name, last_name, job_title, phone_number, email, department_id) VALUES
('Paul', 'Leroy', 'Nurse', '555-8881', 'paul.leroy@hospital.com', 1),
('Sophie', 'Durand', 'Technician', '555-8882', 'sophie.durand@hospital.com', 2),
('Marc', 'Lambert', 'Receptionist', '555-8883', 'marc.lambert@hospital.com', 4),
('Julie', 'Roche', 'Nurse', '555-8884', 'julie.roche@hospital.com', 3);


INSERT INTO appointments (appointment_date, appointment_time, doctor_id, patient_id, reason) VALUES
('2025-01-12', '09:00:00', 1, 1, 'Routine heart check-up'),
('2025-01-15', '10:30:00', 2, 2, 'Headaches and dizziness'),
('2025-01-20', '14:00:00', 3, 3, 'Pediatric evaluation'),
('2025-01-22', '16:00:00', 4, 4, 'Emergency follow-up');


INSERT INTO admissions (patient_id, room_id, admission_date, discharge_date) VALUES
(1, 1, '2025-01-05', '2025-01-10'),
(2, 3, '2025-01-18', NULL),
(3, 2, '2025-01-08', '2025-01-12'),
(4, 4, '2025-01-14', '2025-01-16');


INSERT INTO prescriptions (patient_id, doctor_id, medication_id, prescription_date, dosage_instructions) VALUES
(1, 1, 1, '2025-01-12', '1 tablet every 6 hours'),
(2, 2, 2, '2025-01-15', '1 capsule twice daily'),
(3, 3, 3, '2025-01-20', '1 tablet every 8 hours'),
(4, 4, 4, '2025-01-22', '1 tablet daily with breakfast');
