package com.staysync.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.staysync.dao.ComplaintDao;
import com.staysync.dao.FacilityDao;
import com.staysync.dao.NoticeDao;
import com.staysync.dao.VisitorDao;
import com.staysync.model.Complaint;
import com.staysync.model.Notice;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {
	private final ComplaintDao comDao;
	private final NoticeDao noteDao;
	private final FacilityDao faciDao;
	private final VisitorDao visitorDao;
	
	public UserController(NoticeDao noteDao,ComplaintDao comDao,FacilityDao faciDao,VisitorDao visitorDao) {
		this.comDao = comDao;
		this.noteDao = noteDao;
		this.faciDao = faciDao;
		this.visitorDao = visitorDao;
	}
	
	@GetMapping("/UserDashboard")
	public String userDashboard(Model model,HttpSession session) {
		String email = (String) session.getAttribute("email");
        model.addAttribute("activePage", "Dashboard");
        model.addAttribute("list",noteDao.getByUser());
        model.addAttribute("pendingVisitors", visitorDao.getPendingVisitors(email));
        model.addAttribute("totalBookings", faciDao.getTotalFacilityBookings(email));
        model.addAttribute("activeComplaints", comDao.getActiveComplaints(email));
        model.addAttribute("latestComplaint", comDao.getLatestComplaint(email));
		return "user/UserDashboard";
	}
	
	@GetMapping("/UserComplaint")
	public String userComplaint(Model model, HttpSession session) {

	    String email = (String) session.getAttribute("email");

	    model.addAttribute("activePage", "Complaint");
	    model.addAttribute("list", comDao.getByEmail(email));

	    return "user/UserComplaint";
	}
	
	@GetMapping("/UserFacility")
	public String userFacility(Model model, HttpSession session) {

	    String email = (String) session.getAttribute("email");

	    model.addAttribute("activePage", "Facility");
	    model.addAttribute("facilities", faciDao.getAll());
	    model.addAttribute("bookedList", faciDao.getBookedFacilityIds(email));

	    return "user/UserFacility";
	}
	
	@GetMapping("/UserPayment")
	public String userPayment(Model model) {
        model.addAttribute("activePage", "Payment");
		return "user/UserPayment";
	}
	
	@GetMapping("/UserAnnouncement")
	public String userAnnouncement(
	        @RequestParam(value = "search", required = false) String search,
	        Model model) {

	    String audience = "All";

	    List<Notice> list;

	    if (search != null && !search.trim().isEmpty()) {
	        list = noteDao.searchByAudience(audience, search);
	    } else {
	        list = noteDao.getByAudience(audience);
	    }

	    model.addAttribute("activePage", "Announcement");
	    model.addAttribute("list", list);
	    model.addAttribute("searchText", search);

	    return "user/UserAnnouncement";
	}
	
    @GetMapping("/UserVisitorStatus")
    public String visitorStatus(Model model, HttpSession session) {

        String email = (String) session.getAttribute("email");
        model.addAttribute("activePage","VisitorStatus");
        model.addAttribute("list", visitorDao.getByEmail(email));

        return "user/UserVisitorStatus";
    }
	
	@GetMapping("/AddUserComplaint")
	public String addUserComplaint() {
	    return "user/AddComplaint";
	}
	
	@PostMapping("/SaveUserComplaint")
	public String saveComplaint(@ModelAttribute Complaint c,RedirectAttributes ra) {
	    
	    try {
			if(c.getComplaintId() > 0) {
				c.setStatus("Pending");
				comDao.update(c);
				ra.addFlashAttribute("message", "Complaint updated successfully");
	            ra.addFlashAttribute("type", "success");
			}else{
			    c.setStatus("Pending");
				comDao.save(c);
				ra.addFlashAttribute("message", "Complaint added successfully");
	            ra.addFlashAttribute("type", "success");
			}
	    } catch (Exception e) {
	    	System.out.println(e);
	    	ra.addFlashAttribute("message", "Something went wrong");
	        ra.addFlashAttribute("type", "error");
	    }
	   
	    return "redirect:/UserComplaint";
	}
	
	@GetMapping("/UpdateUserComplaint/{id}")
	public String updateUserComplaint(@PathVariable("id") int id, Model model) {

	    model.addAttribute("com", comDao.getById(id));
	    model.addAttribute("mode", "update");

	    return "user/AddComplaint"; // ✅ direct
	}
	
	@PostMapping("/BookFacility")
	public String bookFacility(@RequestParam("facilityId") int facilityId,
            @RequestParam("date") String date,
            @RequestParam("slot") String slot, HttpSession session) {

	    String email = (String) session.getAttribute("email");

	    if (email == null) {
	        return "redirect:/";
	    }

	    if (!faciDao.isBooked(facilityId, email)) {
	        faciDao.saveBooking(facilityId, email, date, slot);
	    }

	    return "redirect:/UserFacility";
	}
	
    @GetMapping("/UpdateVisitorStatus/{id}/{status}")
    public String updateVisitorStatus(@PathVariable("id") int id, @PathVariable("status") String status) {

        visitorDao.updateStatus(id, status);

        return "redirect:/UserVisitorStatus";
    }
    
    @GetMapping("/Unauthorized")
    public String Unauthorized() {
        return "user/Unauthorized";
    }
	
}
