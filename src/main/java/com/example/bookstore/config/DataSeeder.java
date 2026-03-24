package com.example.bookstore.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {
    @Override
    public void run(String... args) {
        // Intentionally left blank for MySQL seed data managed externally.
    }
}
