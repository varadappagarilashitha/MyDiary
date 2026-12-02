package com.twg.spring.mydiary.controller;

import java.sql.Date;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.EntryBusinessInterface;
import com.twg.spring.mydiary.entities.Entry;

@Controller
public class AddEntryController {

    @Autowired
    private EntryBusinessInterface entryBusinessInterface;

    @GetMapping("/addEntry")
    public String addEntryPage() {
        return "addEntry";
    }

    @PostMapping("/addEntry")
    public String addEntry(
            @RequestParam("entrydate") Date entrydate,
            @RequestParam("description") String description,
            HttpSession session) {

        Entry entry = new Entry();

        entry.setEntrydate(entrydate);
        entry.setDescription(description);

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        entry.setUserid(userId);

        entryBusinessInterface.save(entry);

        return "home";
    }
}