package com.twg.spring.mydiary.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.EntryBusinessInterface;
import com.twg.spring.mydiary.entities.Entry;

@Controller
public class ViewEntriesController {

    @Autowired
    private EntryBusinessInterface entryBusinessInterface;

    @GetMapping("/viewEntries")
    public String viewEntries(Model model, HttpSession session) {

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        List<Entry> entries =
                entryBusinessInterface.findByUserId(userId);

        model.addAttribute("entries", entries);

        return "viewEntries";
    }

    @GetMapping("/deleteEntry")
    public String deleteEntry(@RequestParam("id") int id,
                              HttpSession session) {

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Entry entry = entryBusinessInterface.findById(id);

        if (entry != null && entry.getUserid() == userId) {
            entryBusinessInterface.delete(entry);
        }

        return "redirect:/viewEntries";
    }
}