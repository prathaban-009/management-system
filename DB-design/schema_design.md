# Management System Database Schema

Below is the Entity-Relationship (ER) diagram for the Management System based on the provided SQL queries.

```mermaid
erDiagram
    users {
        BIGINT user_id PK
        VARCHAR first_name
        VARCHAR last_name
        VARCHAR email
        VARCHAR phone
        VARCHAR password_hash
        VARCHAR profile_image_url
        BOOLEAN is_active
    }
    roles {
        BIGINT role_id PK
        VARCHAR role_name
        VARCHAR description
    }
    department {
        INT department_id PK
        VARCHAR department_name
    }
    academic_year {
        INT academic_year_id PK
        VARCHAR year_name
        DATE start_date
        DATE end_date
    }
    student_profile {
        BIGINT student_id PK
        BIGINT user_id FK
        VARCHAR alias
        VARCHAR register_number
        VARCHAR roll_no
        VARCHAR description
        INT department_id FK
        INT academic_year_id FK
        TINYINT current_year
        TINYINT current_semester
        DATE joining_date
    }
    mentors {
        BIGINT mentor_id PK
        BIGINT user_id FK
        INT employee_id
        VARCHAR designation
        INT department_id FK
        DATE joining_date
    }
    admins {
        INT admin_id PK
        BIGINT user_id FK
        INT employee_id
        VARCHAR designation
    }
    statuses {
        INT status_id PK
        VARCHAR status_name
    }
    batch {
        INT batch_id PK
        VARCHAR batch_name
        DATE created_date
        INT status_id FK
        DATE end_date
    }
    batch_staff {
        INT batch_staff_id PK
        INT batch_id FK
        BIGINT mentor_id FK
        VARCHAR assigned_role
        VARCHAR description
        DATE assigned_date
    }
    batch_enrollment {
        INT enrollment_id PK
        BIGINT student_id FK
        INT batch_id FK
        DATE left_date
    }
    course {
        INT course_id PK
        VARCHAR course_code
        VARCHAR course_name
        DOUBLE credits
    }
    batch_course {
        INT batch_course_id PK
        INT batch_id FK
        INT course_id FK
        BIGINT mentor_id FK
        INT academic_year_id FK
        TINYINT semester
    }
    attendance_session {
        BIGINT session_id PK
        INT batch_id FK
        VARCHAR course_name
        BIGINT mentor_id FK
        DATE session_date
        TIME start_time
        TIME end_time
        BOOLEAN is_active
    }
    student_attendance_config {
        INT config_id PK
        VARCHAR config_name
    }
    attendance_record {
        BIGINT attendance_id PK
        BIGINT session_id FK
        BIGINT student_id FK
        VARCHAR status
        INT config_id FK
        TIMESTAMP check_in_time
    }
    geofences {
        BIGINT fence_id PK
        VARCHAR fence_name
        DECIMAL latitude
        DECIMAL longitude
        INT radius_meters
        BOOLEAN is_active
        BIGINT created_by FK
    }
    geofence_assignment {
        BIGINT assignment_id PK
        BIGINT fence_id FK
        INT batch_id FK
        BIGINT student_id FK
        BIGINT session_id FK
        BIGINT assigned_by FK
    }
    face_profile {
        BIGINT profile_id PK
        BIGINT user_id FK
        BLOB face_embedding
        BOOLEAN is_active
    }

    users ||--o{ student_profile : "has"
    users ||--o{ mentors : "has"
    users ||--o{ admins : "has"
    users ||--o{ face_profile : "has"
    department ||--o{ student_profile : "belongs_to"
    department ||--o{ mentors : "belongs_to"
    academic_year ||--o{ student_profile : "enrolled_in"
    academic_year ||--o{ batch_course : "taught_in"
    statuses ||--o{ batch : "has_status"
    batch ||--o{ batch_staff : "assigned"
    batch ||--o{ batch_enrollment : "enrolled"
    batch ||--o{ batch_course : "includes"
    batch ||--o{ attendance_session : "has"
    batch ||--o{ geofence_assignment : "assigned_to"
    mentors ||--o{ batch_staff : "assigned_to"
    mentors ||--o{ batch_course : "teaches"
    mentors ||--o{ attendance_session : "conducts"
    mentors ||--o{ geofences : "creates"
    mentors ||--o{ geofence_assignment : "assigns"
    student_profile ||--o{ batch_enrollment : "enrolled_in"
    student_profile ||--o{ attendance_record : "has"
    student_profile ||--o{ geofence_assignment : "assigned_to"
    course ||--o{ batch_course : "taught_as"
    attendance_session ||--o{ attendance_record : "recorded_in"
    attendance_session ||--o{ geofence_assignment : "assigned_to"
    student_attendance_config ||--o{ attendance_record : "configured_by"
    geofences ||--o{ geofence_assignment : "has"
```
