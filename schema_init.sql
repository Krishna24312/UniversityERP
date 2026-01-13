-- DATABASE 1: AUTH DB
CREATE DATABASE IF NOT EXISTS university_auth;
USE university_auth;

CREATE TABLE users_auth (
    user_id VARCHAR(50) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    role VARCHAR(20) NOT NULL, -- ADMIN, INSTRUCTOR, STUDENT
    password_hash VARCHAR(255) NOT NULL,
    last_login DATETIME
);

-- DATABASE 2: ERP DB
CREATE DATABASE IF NOT EXISTS university_erp;
USE university_erp;

CREATE TABLE students (
    user_id VARCHAR(50) PRIMARY KEY,
    roll_no VARCHAR(20),
    program VARCHAR(50),
    year INT
);

CREATE TABLE instructors (
    user_id VARCHAR(50) PRIMARY KEY,
    department VARCHAR(50)
);

CREATE TABLE courses (
    code VARCHAR(20) PRIMARY KEY,
    title VARCHAR(100),
    credits INT
);

CREATE TABLE sections (
    id VARCHAR(20) PRIMARY KEY,
    course_code VARCHAR(20),
    instructor_id VARCHAR(50),
    day_time VARCHAR(50),
    room VARCHAR(20),
    capacity INT,
    semester VARCHAR(20),
    year INT,
    reg_deadline DATE,
    drop_deadline DATE,
    FOREIGN KEY (course_code) REFERENCES courses(code)
);


CREATE TABLE enrollments (
    id VARCHAR(50) PRIMARY KEY,
    student_id VARCHAR(50),
    section_id VARCHAR(20),
    status VARCHAR(20), -- ACTIVE, DROPPED
    FOREIGN KEY (student_id) REFERENCES students(user_id),
    FOREIGN KEY (section_id) REFERENCES sections(id)
);