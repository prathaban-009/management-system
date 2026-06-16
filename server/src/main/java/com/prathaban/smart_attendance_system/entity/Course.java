package com.prathaban.smart_attendance_system.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "course")
public class Course {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_id")
    private Integer courseId;

    @Column(name = "course_code", length = 40)
    private String courseCode;

    @Column(name = "course_name", nullable = false, length = 40)
    private String courseName;

    @Column(name = "credits")
    private Double credits;
}
