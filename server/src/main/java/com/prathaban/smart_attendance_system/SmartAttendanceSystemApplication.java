package com.prathaban.smart_attendance_system;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

@SpringBootApplication
@EnableJpaAuditing
public class SmartAttendanceSystemApplication {

	public static void main(String[] args) {
		SpringApplication.run(SmartAttendanceSystemApplication.class, args);
	}

}
