DROP TABLE IF EXISTS blood_bank_queue;
DROP TABLE IF EXISTS donations;
DROP TABLE IF EXISTS health_screenings;
DROP TABLE IF EXISTS donors;
DROP TABLE IF EXISTS medical_staff;

CREATE TABLE medical_staff (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'nurse',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE donors (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(30),
    ic_number VARCHAR(50) UNIQUE NOT NULL,
    address TEXT,
    gender VARCHAR(20),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE health_screenings (
    id SERIAL PRIMARY KEY,
    donor_id INTEGER REFERENCES donors(id) ON DELETE CASCADE,
    staff_id INTEGER REFERENCES medical_staff(id) ON DELETE SET NULL,
    screening_date TIMESTAMP NOT NULL,
    blood_type VARCHAR(5),
    weight NUMERIC(5,2),
    height NUMERIC(5,2),
    disease TEXT,
    result VARCHAR(30),
    remarks TEXT
);

CREATE TABLE donations (
    id SERIAL PRIMARY KEY,
    donor_id INTEGER REFERENCES donors(id) ON DELETE CASCADE,
    staff_id INTEGER REFERENCES medical_staff(id) ON DELETE SET NULL,
    donation_date TIMESTAMP NOT NULL,
    status VARCHAR(50),
    notes TEXT
);

CREATE TABLE blood_bank_queue (
    id SERIAL PRIMARY KEY,
    blood_record_id VARCHAR(50) UNIQUE NOT NULL,
    donor_id INTEGER REFERENCES donors(id) ON DELETE CASCADE,
    staff_id INTEGER REFERENCES medical_staff(id) ON DELETE SET NULL,
    collected_date DATE NOT NULL,
    blood_type VARCHAR(5),
    queue_status VARCHAR(50) DEFAULT 'Queued',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INTENTIONAL HIGH VULNERABILITY: plaintext staff passwords for lab demonstration.
INSERT INTO medical_staff(username, password, full_name, role) VALUES
('nurse01', 'Password123', 'Nurse Aina', 'nurse'),
('doctor01', 'Doctor123', 'Dr. Hakim', 'doctor');

INSERT INTO donors(full_name, email, phone, ic_number, address, gender, date_of_birth) VALUES
('Ahmad Zaki', 'ahmad@example.com', '0123456789', '900101-10-1234', 'Kuala Lumpur', 'Male', '1990-01-01'),
('Siti Aminah', 'siti@example.com', '0134567890', '920202-08-5678', 'Shah Alam', 'Female', '1992-02-02');

INSERT INTO health_screenings(donor_id, staff_id, screening_date, blood_type, weight, height, disease, result, remarks) VALUES
(1, 1, CURRENT_TIMESTAMP, 'O+', 72.5, 171.0, 'None', 'Passed', 'Eligible for donation'),
(2, 2, CURRENT_TIMESTAMP, 'A+', 55.3, 160.0, 'Fever last week', 'Pending', 'Recheck temperature');

INSERT INTO donations(donor_id, staff_id, donation_date, status, notes) VALUES
(1, 1, CURRENT_TIMESTAMP, 'Completed', 'Blood successfully taken');

INSERT INTO blood_bank_queue(blood_record_id, donor_id, staff_id, collected_date, blood_type, queue_status) VALUES
('BR-0001', 1, 1, CURRENT_DATE, 'O+', 'Queued');
