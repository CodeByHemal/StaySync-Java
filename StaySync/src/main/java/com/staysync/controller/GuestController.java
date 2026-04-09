package com.staysync.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.staysync.dao.VisitorDao;
import com.staysync.model.Visitor;

@Controller
public class GuestController {

    private final VisitorDao visitorDao;
    
    public GuestController(VisitorDao visitorDao) {
        this.visitorDao = visitorDao;
    }

    // FORM PAGE
    @GetMapping("/VisitorRequest")
    public String visitorForm(Model model) {
    	model.addAttribute("activePage", "Request");
        return "guest/VisitorRequest";
    }

    // SAVE REQUEST
    @PostMapping("/SaveVisitor")
    public String saveVisitor(@ModelAttribute Visitor v) {

        visitorDao.save(v);
        return "redirect:/VisitorStatus";
    }

    // STATUS PAGE
    @GetMapping("/VisitorStatus")
    public String visitorStatus(Model model) {
    	model.addAttribute("activePage", "Status");
        model.addAttribute("list", visitorDao.getAll());

        return "guest/VisitorStatus";
    }
}