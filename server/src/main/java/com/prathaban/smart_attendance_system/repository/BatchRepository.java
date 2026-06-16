package com.prathaban.smart_attendance_system.repository;

import com.prathaban.smart_attendance_system.entity.Batch;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface BatchRepository extends JpaRepository<Batch, Integer> {
}
