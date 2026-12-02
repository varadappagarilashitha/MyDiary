package com.twg.spring.mydiary.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.UserBusinessInterface;
import com.twg.spring.mydiary.entities.User;

@Controller
public class LoginController {

    @Autowired
    private UserBusinessInterface userBusinessInterface;

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        HttpSession session) {

        for (User user : userBusinessInterface.findAll()) {

            if (user.getUsername().equals(username)
                    && user.getPassword().equals(password)) {

                session.setAttribute("userId", user.getId());
                session.setAttribute("username", user.getUsername());

                return "home";
            }
        }

        return "login";
    }
}