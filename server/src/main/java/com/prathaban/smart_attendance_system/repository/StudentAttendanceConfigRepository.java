package com.prathaban.smart_attendance_system.repository;

import com.prathaban.smart_attendance_system.entity.StudentAttendanceConfig;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface StudentAttendanceConfigRepository extends JpaRepository<StudentAttendanceConfig, Integer> {
}
