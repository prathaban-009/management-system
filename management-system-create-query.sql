create schema management_system;
use management_system;
create table Roles(
	role_id BIGINT 	auto_increment PRIMARY KEY,
    role_name VARCHAR(100) not NULL,
	description varchar(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

create table Users(
	user_id BIGINT auto_increment primary key,
    first_name varchar(100) not null,
    last_name varchar(100),
    email varchar(255) unique,
    phone varchar(100),
    password_hash varchar(255) not null,
    profile_image_url varchar(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

create table department(
	department_id int auto_increment primary key,
    department_name varchar(60)
);
create table Academic_Year(
	academic_year_id int auto_increment primary key,
    year_name varchar(60) not null,
    start_date date not null,
	end_date date
);
create table Student_profile(
	student_id BIGINT auto_increment primary key,
    user_id bigint,
    alias varchar(100),
    register_number varchar(70),
    roll_no varchar(70),
	description varchar(500),
    department_id int,
    current_year TINYINT NOT NULL,
    current_semester TINYINT NOT NULL,
    joining_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
	foreign key (department_id) references department(department_id),
    foreign key (user_id) references users(user_id)
);

alter table Student_profile ADD academic_year int,
ADD CONSTRAINT foreign key (academic_year) references Academic_Year(academic_year_id);

create table mentors(
	mentor_id bigint auto_increment primary key,
    user_id bigint ,
    employee_id int,
	designation varchar(60),
    department_id int,
    joining_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
	foreign key (department_id) references department(department_id),
    foreign key (user_id) references users(user_id)
);

create table admins(
	admin_id int auto_increment primary key,
    user_id bigint,
    employee_id int,
    designation varchar(60),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    foreign key (user_id) references users(user_id)
);

CREATE TABLE statuses (
    status_id INT PRIMARY KEY AUTO_INCREMENT,
    status_name VARCHAR(50) NOT NULL UNIQUE
);

create table batch(
	batch_id int auto_increment primary key,
    batch_name varchar(60) not null,
    created_date DATE NOT NULL,
    status_id int,
    end_date date,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (status_id) REFERENCES statuses(status_id)
);

create table batch_staff(
	batch_staff_id int auto_increment primary key,
    batch_id int not null,
    mentor_id bigint not null,
    assigned_role varchar(60),
    description varchar(255),
    assigned_date Date,
    
    foreign key (batch_id) references batch(batch_id),
    foreign key (mentor_id) references mentors(mentor_id)
);
create table batch_enrollment(
	enrollment_id int auto_increment primary key,
    student_id bigint not null,
    batch_id int not null,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP not null,
	left_date date,
    foreign key (student_id) references Student_profile(student_id)
);
alter table batch_enrollment ADD CONSTRAINT foreign key (student_id) references Student_profile(student_id);
create table course(
	course_id int auto_increment primary key,
    course_code  varchar(40),
	course_name varchar(40) not null,
	credits double
);

ALTER table subject  
RENAME TO course;
ALTER TABLE course
RENAME COLUMN subject_name TO course_name;

create table Batch_course(
	batch_course_id int auto_increment primary key,
    batch_id int ,
    course_id int ,
    mentor_id bigint,
    academic_year_id int,
    semester tinyint ,
     CHECK (semester >= 18),
     foreign key (batch_id) references batch(batch_id),
     foreign key (course_id) references course(course_id),
     foreign key (mentor_id) references mentors(mentor_id),
     foreign key (academic_year_id) references Academic_Year(academic_year_id)
);

create table attendace_session(
	session_id bigint auto_increment primary key,
    batch_id int,
    subject_name varchar(40),
    mentor_id bigint,
    session_date date,
    start_time TIME,
    end_time TIME,
    isActive boolean,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP ,
	foreign key (batch_id) references batch(batch_id)
);

create table student_attendance_config(
	config_id int auto_increment primary key,
    config_name varchar(50)
);

create table attendance_record(
	attendance_id bigint auto_increment primary key,
    session_id bigint not null,
    student_id bigint not null,
    status varchar(30),
    config_id int,
    check_in_time timestamp,
    foreign key (session_id) references attendace_session(session_id),
    foreign key (student_id) references Student_profile(student_id),
    foreign key (config_id) references student_attendance_config(config_id)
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

    FOREIGN KEY (created_by)
    REFERENCES mentors(mentor_id)
);
CREATE TABLE geofence_assignment (
    assignment_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    fence_id BIGINT NOT NULL,

    batch_id int NULL,
    student_id BIGINT NULL,
    session_id BIGINT NULL,

    assigned_by BIGINT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fence_id)
        REFERENCES geofences(fence_id),

    FOREIGN KEY (batch_id)
        REFERENCES batch(batch_id),

    FOREIGN KEY (student_id)
        REFERENCES student_profile(student_id),

    FOREIGN KEY (session_id)
        REFERENCES attendace_session(session_id)
);
 
create table face_profile(
	profile_id bigint primary key auto_increment,
    user_id bigint not null,
	face_embedding BLOB NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
	 FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);


