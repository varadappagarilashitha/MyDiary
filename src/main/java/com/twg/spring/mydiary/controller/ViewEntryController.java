package com.twg.spring.mydiary.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.EntryBusinessInterface;
import com.twg.spring.mydiary.entities.Entry;

@Controller
public class ViewEntryController {

    @Autowired
    private EntryBusinessInterface entryBusinessInterface;

    @GetMapping("/viewEntry")
    public String viewEntry(@RequestParam("id") int id,
                            Model model,
                            HttpSession session) {

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Entry entry = entryBusinessInterface.findById(id);

        if (entry == null || entry.getUserid() != userId) {
            return "redirect:/viewEntries";
        }

        model.addAttribute("entry", entry);

        return "viewEntry";
    }
}