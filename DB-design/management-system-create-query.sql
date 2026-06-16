CREATE SCHEMA IF NOT EXISTS management_system;
USE management_system;

CREATE TABLE roles (
    role_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(100),
    password_hash VARCHAR(255) NOT NULL,
    profile_image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(60) NOT NULL
);

CREATE TABLE academic_year (
    academic_year_id INT AUTO_INCREMENT PRIMARY KEY,
    year_name VARCHAR(60) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE
);

CREATE TABLE student_profile (
    student_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    alias VARCHAR(100),
    register_number VARCHAR(70),
    roll_no VARCHAR(70),
    description VARCHAR(500),
    department_id INT,
    academic_year_id INT,
    current_year TINYINT NOT NULL,
    current_semester TINYINT NOT NULL,
    joining_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (academic_year_id) REFERENCES academic_year(academic_year_id)
);

CREATE TABLE mentors (
    mentor_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    employee_id INT,
    designation VARCHAR(60),
    department_id INT,
    joining_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    employee_id INT,
    designation VARCHAR(60),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE statuses (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE batch (
    batch_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_name VARCHAR(60) NOT NULL,
    created_date DATE NOT NULL,
    status_id INT,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (status_id) REFERENCES statuses(status_id)
);

CREATE TABLE batch_staff (
    batch_staff_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT NOT NULL,
    mentor_id BIGINT NOT NULL,
    assigned_role VARCHAR(60),
    description VARCHAR(255),
    assigned_date DATE,
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id),
    FOREIGN KEY (mentor_id) REFERENCES mentors(mentor_id)
);

CREATE TABLE batch_enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    batch_id INT NOT NULL,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NOT NULL,
    left_date DATE,
    FOREIGN KEY (student_id) REFERENCES student_profile(student_id),
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id)
);

CREATE TABLE course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(40),
    course_name VARCHAR(40) NOT NULL,
    credits DOUBLE
);

CREATE TABLE batch_course (
    batch_course_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT,
    course_id INT,
    mentor_id BIGINT,
    academic_year_id INT,
    semester TINYINT,
    CHECK (semester > 0),
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (mentor_id) REFERENCES mentors(mentor_id),
    FOREIGN KEY (academic_year_id) REFERENCES academic_year(academic_year_id)
);

CREATE TABLE attendance_session (
    session_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT,
    course_name VARCHAR(40),
    mentor_id BIGINT,
    session_date DATE,
    start_time TIME,
    end_time TIME,
    is_active BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id),
    FOREIGN KEY (mentor_id) REFERENCES mentors(mentor_id)
);

CREATE TABLE student_attendance_config (
    config_id INT AUTO_INCREMENT PRIMARY KEY,
    config_name VARCHAR(50)
);

CREATE TABLE attendance_record (
    attendance_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    session_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    status VARCHAR(30),
    config_id INT,
    check_in_time TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES attendance_session(session_id),
    FOREIGN KEY (student_id) REFERENCES student_profile(student_id),
    FOREIGN KEY (config_id) REFERENCES student_attendance_config(config_id)
);

CREATE TABLE geofences (
    fence_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    fence_name VARCHAR(100) NOT NULL,
    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    radius_meters INT NOT NULL CHECK (radius_meters > 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES mentors(mentor_id)
);

CREATE TABLE geofence_assignment (
    assignment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    fence_id BIGINT NOT NULL,
    batch_id INT NULL,
    student_id BIGINT NULL,
    session_id BIGINT NULL,
    assigned_by BIGINT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (fence_id) REFERENCES geofences(fence_id),
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id),
    FOREIGN KEY (student_id) REFERENCES student_profile(student_id),
    FOREIGN KEY (session_id) REFERENCES attendance_session(session_id),
    FOREIGN KEY (assigned_by) REFERENCES mentors(mentor_id)
);

CREATE TABLE face_profile (
    profile_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    face_embedding BLOB NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
