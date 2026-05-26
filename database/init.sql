-- Database Initialization Script for Student Fee Management System
-- MySQL Database

-- Create database
CREATE DATABASE IF NOT EXISTS student_fee_db;
USE student_fee_db;

-- Drop existing tables if they exist
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS fee_records;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS admins;

-- Create admins table
CREATE TABLE admins (
    admin_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    role VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL
);

-- Create students table
CREATE TABLE students (
    student_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    course VARCHAR(100) NOT NULL,
    enrollment_number VARCHAR(50) UNIQUE NOT NULL,
    year_of_study INT,
    is_active BOOLEAN DEFAULT TRUE
);

-- Create fee_records table
CREATE TABLE fee_records (
    fee_record_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    total_fees DECIMAL(10, 2) NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    due_amount DECIMAL(10, 2) NOT NULL,
    last_payment_date DATE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP NULL,
    status VARCHAR(20),
    remarks VARCHAR(500),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Create payments table
CREATE TABLE payments (
    payment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    fee_record_id BIGINT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_mode VARCHAR(50),
    transaction_id VARCHAR(100),
    receipt_number VARCHAR(50),
    remarks VARCHAR(500),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100),
    FOREIGN KEY (fee_record_id) REFERENCES fee_records(fee_record_id) ON DELETE CASCADE
);

-- Insert sample admin users
-- Default password for all: 'admin123' (hashed using SHA-256)
-- Hash: 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9

INSERT INTO admins (username, password, full_name, email, phone, role) VALUES
('admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'System Administrator', 'admin@college.edu', '9876543210', 'SUPER_ADMIN'),
('accountant', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'John Accountant', 'accountant@college.edu', '9876543211', 'ACCOUNTANT');

-- Insert sample students
-- Default password for all: 'student123' (hashed using SHA-256)
-- Hash: 6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090

INSERT INTO students (name, email, password, phone, course, enrollment_number, year_of_study) VALUES
('Rahul Sharma', 'rahul.sharma@student.edu', '6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090', '9876543201', 'B.Tech Computer Science', 'CS2023001', 2),
('Priya Patel', 'priya.patel@student.edu', '6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090', '9876543202', 'B.Tech Computer Science', 'CS2023002', 2),
('Amit Kumar', 'amit.kumar@student.edu', '6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090', '9876543203', 'B.Tech Mechanical', 'ME2023001', 3),
('Sneha Reddy', 'sneha.reddy@student.edu', '6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090', '9876543204', 'B.Tech Electronics', 'EC2023001', 1),
('Arjun Singh', 'arjun.singh@student.edu', '6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090', '9876543205', 'B.Tech Civil', 'CE2023001', 4);

-- Insert sample fee records
INSERT INTO fee_records (student_id, academic_year, semester, total_fees, amount_paid, due_amount, status, remarks) VALUES
(1, '2023-2024', 'Semester 3', 75000.00, 50000.00, 25000.00, 'PARTIAL', 'Installment plan active'),
(1, '2023-2024', 'Semester 4', 75000.00, 0.00, 75000.00, 'UNPAID', NULL),
(2, '2023-2024', 'Semester 3', 75000.00, 75000.00, 0.00, 'PAID', 'Paid in full'),
(2, '2023-2024', 'Semester 4', 75000.00, 30000.00, 45000.00, 'PARTIAL', NULL),
(3, '2022-2023', 'Semester 5', 80000.00, 80000.00, 0.00, 'PAID', NULL),
(3, '2023-2024', 'Semester 6', 80000.00, 40000.00, 40000.00, 'PARTIAL', 'Scholarship pending'),
(4, '2023-2024', 'Semester 1', 70000.00, 35000.00, 35000.00, 'PARTIAL', 'First installment paid'),
(4, '2023-2024', 'Semester 2', 70000.00, 0.00, 70000.00, 'UNPAID', NULL),
(5, '2022-2023', 'Semester 7', 85000.00, 85000.00, 0.00, 'PAID', NULL),
(5, '2023-2024', 'Semester 8', 85000.00, 20000.00, 65000.00, 'PARTIAL', 'Final semester');

-- Insert sample payments
INSERT INTO payments (fee_record_id, amount, payment_date, payment_mode, transaction_id, receipt_number, created_by, remarks) VALUES
(1, 25000.00, '2023-07-15', 'ONLINE', 'TXN123456789', 'REC001', 'System Administrator', 'First installment'),
(1, 25000.00, '2023-09-20', 'CASH', NULL, 'REC002', 'System Administrator', 'Second installment'),
(3, 75000.00, '2023-07-10', 'ONLINE', 'TXN987654321', 'REC003', 'System Administrator', 'Full payment'),
(4, 30000.00, '2023-08-05', 'CARD', 'TXN456789123', 'REC004', 'John Accountant', 'Partial payment'),
(5, 80000.00, '2023-01-15', 'ONLINE', 'TXN789123456', 'REC005', 'System Administrator', 'Semester 5 full payment'),
(6, 40000.00, '2023-07-25', 'UPI', 'TXN321654987', 'REC006', 'John Accountant', 'First installment'),
(7, 35000.00, '2023-08-01', 'CHEQUE', 'CHQ123456', 'REC007', 'System Administrator', 'Cheque payment'),
(9, 85000.00, '2023-01-20', 'ONLINE', 'TXN654987321', 'REC008', 'System Administrator', 'Semester 7 full payment'),
(10, 20000.00, '2023-07-30', 'CASH', NULL, 'REC009', 'John Accountant', 'Partial payment for final semester');

-- Update last payment dates in fee_records
UPDATE fee_records SET last_payment_date = '2023-09-20' WHERE fee_record_id = 1;
UPDATE fee_records SET last_payment_date = '2023-07-10' WHERE fee_record_id = 3;
UPDATE fee_records SET last_payment_date = '2023-08-05' WHERE fee_record_id = 4;
UPDATE fee_records SET last_payment_date = '2023-01-15' WHERE fee_record_id = 5;
UPDATE fee_records SET last_payment_date = '2023-07-25' WHERE fee_record_id = 6;
UPDATE fee_records SET last_payment_date = '2023-08-01' WHERE fee_record_id = 7;
UPDATE fee_records SET last_payment_date = '2023-01-20' WHERE fee_record_id = 9;
UPDATE fee_records SET last_payment_date = '2023-07-30' WHERE fee_record_id = 10;

-- Create indexes for better performance
CREATE INDEX idx_student_email ON students(email);
CREATE INDEX idx_student_enrollment ON students(enrollment_number);
CREATE INDEX idx_fee_record_student ON fee_records(student_id);
CREATE INDEX idx_fee_record_status ON fee_records(status);
CREATE INDEX idx_payment_fee_record ON payments(fee_record_id);
CREATE INDEX idx_payment_date ON payments(payment_date);

-- Display summary
SELECT 'Database initialization completed successfully!' AS status;
SELECT COUNT(*) AS admin_count FROM admins;
SELECT COUNT(*) AS student_count FROM students;
SELECT COUNT(*) AS fee_record_count FROM fee_records;
SELECT COUNT(*) AS payment_count FROM payments;

-- Show login credentials
SELECT '=== LOGIN CREDENTIALS ===' AS info;
SELECT 'Admin Login:' AS type, 'Username: admin' AS username, 'Password: admin123' AS password
UNION ALL
SELECT 'Student Login:', 'Email: rahul.sharma@student.edu', 'Password: student123';
