package com.example.MicroCourse.customer.mvc;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AuthSelectionController {

    @GetMapping("/login")
    public String loginSelection() {
        return "login-selection";
    }

    @GetMapping("/register")
    public String registerSelection() {
        return "register-selection";
    }
}
