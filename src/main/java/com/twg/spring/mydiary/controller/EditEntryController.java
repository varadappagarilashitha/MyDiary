package com.twg.spring.mydiary.controller;

import java.sql.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.twg.spring.mydiary.business.EntryBusinessInterface;
import com.twg.spring.mydiary.entities.Entry;

@Controller
public class EditEntryController {

    @Autowired
    private EntryBusinessInterface entryBusinessInterface;

    @GetMapping("/editEntry")
    public String editEntryPage(@RequestParam("id") int id,
                                org.springframework.ui.Model model) {

        Entry entry = entryBusinessInterface.findById(id);
        model.addAttribute("entry", entry);

        return "editEntry";
    }

    @PostMapping("/editEntry")
    public String editEntry(@RequestParam("id") int id,
                            @RequestParam("entrydate") Date entrydate,
                            @RequestParam("description") String description) {

        Entry entry = entryBusinessInterface.findById(id);

        entry.setEntrydate(entrydate);
        entry.setDescription(description);

        entryBusinessInterface.update(entry);

        return "redirect:/viewEntries";
    }
}