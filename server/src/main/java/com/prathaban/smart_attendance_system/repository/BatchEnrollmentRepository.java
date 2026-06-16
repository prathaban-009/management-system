package com.prathaban.smart_attendance_system.repository;

import com.prathaban.smart_attendance_system.entity.BatchEnrollment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface BatchEnrollmentRepository extends JpaRepository<BatchEnrollment, Integer> {
}
