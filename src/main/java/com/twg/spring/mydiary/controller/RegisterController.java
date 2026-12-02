package com.twg.spring.mydiary.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.UserBusinessInterface;
import com.twg.spring.mydiary.entities.User;

@Controller
public class RegisterController {

    @Autowired
    private UserBusinessInterface userBusinessInterface;

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword) {

        if (!password.equals(confirmPassword)) {
            return "register";
        }

        User user = new User();

        user.setUsername(username);
        user.setPassword(password);

        userBusinessInterface.save(user);

        return "login";
    }
}