package com.prathaban.smart_attendance_system.repository;

import com.prathaban.smart_attendance_system.entity.Geofence;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface GeofenceRepository extends JpaRepository<Geofence, Long> {
}
