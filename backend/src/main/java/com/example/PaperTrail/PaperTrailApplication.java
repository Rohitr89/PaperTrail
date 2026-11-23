package com.example.PaperTrail;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;

@SpringBootApplication
@EnableCaching
public class PaperTrailApplication {

	public static void main(String[] args) {
		SpringApplication.run(PaperTrailApplication.class, args);
	}

}
