package com.prathaban.smart_attendance_system.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDate;

@Getter
@Setter
@Entity
@Table(name = "student_profile")
public class StudentProfile extends BaseAuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_id")
    private Long studentId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private User user;

    @Column(name = "alias", length = 100)
    private String alias;

    @Column(name = "register_number", length = 70)
    private String registerNumber;

    @Column(name = "roll_no", length = 70)
    private String rollNo;

    @Column(name = "description", length = 500)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "department_id")
    private Department department;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "academic_year_id")
    private AcademicYear academicYear;

    @Column(name = "current_year", nullable = false)
    private Byte currentYear;

    @Column(name = "current_semester", nullable = false)
    private Byte currentSemester;

    @Column(name = "joining_date", nullable = false)
    private LocalDate joiningDate;
}
