package com.example.MicroCourse.config;

import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice
public class SessionConfig {

    @ModelAttribute("loggedInInstructorId")
    public Long loggedInInstructorId(HttpSession session) {
        return (Long) session.getAttribute("instructorId");
    }

    @ModelAttribute("loggedInCustomerId")
    public Long loggedInCustomerId(HttpSession session) {
        return (Long) session.getAttribute("customerId");
    }
}