package com.staysync.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.staysync.dao.VisitorDao;
import com.staysync.model.Visitor;

import java.util.List;

@Controller
public class SecurityController {
	
	private final VisitorDao visitorDao;
	
	public SecurityController(VisitorDao visitorDao) {
		this.visitorDao = visitorDao;
	}
	
	@GetMapping("/SecurityDashboard")
	public String securityDashboard(Model model) {
        model.addAttribute("activePage", "Dashboard");
        List<Visitor> list = visitorDao.getActiveVisitors();
        model.addAttribute("pendingVisitors", visitorDao.getPendingVisitorsCount());
        model.addAttribute("checkInVisitors", visitorDao.getCheckInVisitorsCount());
        model.addAttribute("checkOutVisitors", visitorDao.getCheckOutVisitorsCount());
        model.addAttribute("visitors", list);
		return "security/SecurityDashboard";
	}
	
	@GetMapping("/SecurityVerification")
	public String securityVerification(Model model) {
        model.addAttribute("activePage", "Verification");
		return "security/SecurityVerification";
	}
	
	@PostMapping("/VerifyVisitor")
	public String verifyVisitor(@RequestParam("code") String code, Model model) {

	    List<Visitor> v = visitorDao.getByCode(code);

	    model.addAttribute("visitor", v);
	    return "security/SecurityVerification";
	}
	
	@PostMapping("/approveVisitor")
	public String approveVisitor(@RequestParam("id") int id) {

	    visitorDao.updateStatus(id, "Check In");
	    return "redirect:/SecurityDashboard";
	}
	
	@PostMapping("/deniedVisitor")
	public String deniedVisitor(@RequestParam("id") int id) {

	    visitorDao.updateStatus(id, "Denied");
	    return "redirect:/SecurityDashboard";
	}
	
	@GetMapping("/checkout")
	public String checkout(@RequestParam("id") int id) {

	    visitorDao.checkout(id, "Check Out");

	    return "redirect:/SecurityDashboard";
	}

	
	
}
