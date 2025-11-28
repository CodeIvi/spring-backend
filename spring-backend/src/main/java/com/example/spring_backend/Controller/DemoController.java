package com.example.spring_backend.Controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DemoController {
    @GetMapping("/api/saludo")
    public String saludo() {
        return "Hola desde Spring Boot y Docker 🐳";
    }
}