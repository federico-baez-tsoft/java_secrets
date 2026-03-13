package com.example;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    private static final String API_KEY = "sk_live_1234567890abcdef1234567890abcdef";

    @GetMapping("/hello")
    public String hello() {
        return "Hello World! API Key: " + API_KEY;
    }
}