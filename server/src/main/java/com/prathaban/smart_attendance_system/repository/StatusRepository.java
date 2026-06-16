package com.prathaban.smart_attendance_system.repository;

import com.prathaban.smart_attendance_system.entity.Status;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface StatusRepository extends JpaRepository<Status, Integer> {
}
