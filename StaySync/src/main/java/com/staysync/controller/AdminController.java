package com.staysync.controller;


import org.springframework.beans.factory.annotation.Autowired;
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
import com.staysync.dao.PaymentDao;
import com.staysync.dao.ResidentDao;
import com.staysync.dao.VisitorDao;
import com.staysync.gmail.EmailService;
import com.staysync.model.Complaint;
import com.staysync.model.Facility;
import com.staysync.model.Notice;
import com.staysync.model.PasswordUtil;
import com.staysync.model.Resident;


@Controller
public class AdminController {
	
	private final ResidentDao resDao;
	private final ComplaintDao comDao;
	private final NoticeDao noteDao;
	private final FacilityDao faciDao;
	private final VisitorDao visitDao;
	private final PaymentDao payDao;
	
	@Autowired
	private EmailService emailService;
	
	public AdminController(ResidentDao resDao,ComplaintDao comDao,
			NoticeDao noteDao,FacilityDao faciDao,
			VisitorDao visitDao,PaymentDao payDao) {
		this.resDao = resDao;
		this.comDao = comDao;
		this.noteDao = noteDao;
		this.faciDao = faciDao;
		this.visitDao = visitDao;
		this.payDao = payDao;
	}
	
	@GetMapping("/AdminDashboard")
	public String adminDashboard(Model model) {
        model.addAttribute("activePage", "Dashboard");
        model.addAttribute("totalResidents", resDao.getTotalResidents());
        model.addAttribute("totalVisitors", resDao.getTotalVisitors());
        model.addAttribute("totalComplaints", resDao.getTotalComplaints());
		return "admin/AdminDashboard";
	}
	
	@GetMapping("/AdminResident")
	public String adminResident(
	        @RequestParam(value = "keyword", required = false) String keyword,
	        Model model) {

	    model.addAttribute("activePage", "Resident");
	    model.addAttribute("totalResidents", resDao.getTotalResidents());
	    model.addAttribute("totalSecurity", resDao.getTotalSecurity());
	    model.addAttribute("activeUsers", resDao.getActiveUsersCount());
	    model.addAttribute("inactiveUsers", resDao.getInactiveUsersCount());


	    if (keyword == null || keyword.trim().isEmpty()) {
	        model.addAttribute("list", resDao.getAll());
	    } else {
	        model.addAttribute("list", resDao.searchUsers(keyword));
	        model.addAttribute("searchText", keyword);
	    }

	    return "admin/AdminResident";
	}
	
	@GetMapping("/AddResident")
	public String addResident(Model model) {
		return "admin/AddResident";
	}
	
	@GetMapping("/UpdateResident/{id}")
	public String updateResident(@PathVariable("id") int id,Model model) {
		model.addAttribute("res",resDao.getById(id));
		model.addAttribute("mode", "update");
		return "admin/AddResident";
	}
	
	@GetMapping("/AdminComplaint")
	public String adminComplaint(
	        @RequestParam(value = "keyword", required = false) String keyword,
	        Model model) {

	    model.addAttribute("activePage", "Complaint");

	    if (keyword == null || keyword.trim().isEmpty()) {
	        model.addAttribute("list", comDao.getAll());
	    } else {
	        model.addAttribute("list", comDao.searchComplaint(keyword));
	        model.addAttribute("searchText", keyword);
	    }

	    return "admin/AdminComplaint";
	}
	
	@GetMapping("/AddComplaint")
	public String addComplaint(Model model) {
		return "admin/AddComplaint";
	}
	
	@GetMapping("/UpdateComplaint/{id}")
	public String updateComplaint(@PathVariable("id") int id,Model model) {
		model.addAttribute("com",comDao.getById(id));
		model.addAttribute("mode", "update");
		return "admin/AddComplaint";
	}
	
	@GetMapping("/AdminVisitor")
	public String adminVisitor(Model model) {
        model.addAttribute("activePage", "Visitor");
        model.addAttribute("totalVisitors", resDao.getTotalVisitors());
        model.addAttribute("list", visitDao.getAllVisitors());
		return "admin/AdminVisitor";
	}
	
	@GetMapping("/AddVisitor")
	public String addVisitor(Model model) {
		return "admin/AddVisitor";
	}
	
	@GetMapping("/AdminAnnouncement")
	public String adminAnnouncement(
	        @RequestParam(value = "keyword", required = false) String keyword,
	        Model model) {

	    model.addAttribute("activePage", "Notice");

	    if (keyword == null || keyword.trim().isEmpty()) {
	        model.addAttribute("list", noteDao.getAll());
	    } else {
	        model.addAttribute("list", noteDao.searchNotice(keyword));
	        model.addAttribute("searchText", keyword);
	    }

	    return "admin/AdminAnnouncement";
	}
	
	@GetMapping("/AddNotice")
	public String adminNotice(Model model) {
		return "admin/AddNotice";
	}
	
	@GetMapping("/UpdateNotice/{id}")
	public String updateNotice(@PathVariable("id") int id,Model model) {
		model.addAttribute("note",noteDao.getById(id));
		model.addAttribute("mode", "update");
		return "admin/AddNotice";
	}
	
	@GetMapping("/AdminFacilitie")
	public String adminFacilitie(Model model) {
        model.addAttribute("activePage", "Facilitie");
        model.addAttribute("list",faciDao.getAll());
        model.addAttribute("totalFacilitie",faciDao.getTotalFacilities());
        model.addAttribute("totalBookedFacilitie",faciDao.getTotalBookedFacilities());
		return "admin/AdminFacilitie";
	}
	
	@GetMapping("/AddFacility")
	public String adminFacility(Model model) {
		return "admin/AddFacilitie";
	}
	
	@GetMapping("/UpdateFacility/{id}")
	public String updateFacility(@PathVariable("id") int id,Model model) {
		model.addAttribute("faci",faciDao.getById(id));
		model.addAttribute("mode", "update");
		return "admin/AddFacilitie";
	}
	
	@GetMapping("/AdminBilling")
	public String adminBilling(Model model) {
		model.addAttribute("activePage", "Billing");
		return "admin/AdminBilling";
	}
	
	@PostMapping("/SaveResident")
	public String saveResident(@ModelAttribute Resident r,RedirectAttributes ra,Model model) {
		
		int result;
		try {
			if(r.getId() > 0) {
				if (!r.getImageFile().isEmpty()) {
		            r.setProfileImage(r.getImageFile().getBytes());
		        }
				resDao.update(r);
				ra.addFlashAttribute("message", "Resident updated successfully");
	            ra.addFlashAttribute("type", "success");
			}else{
				
				
				if (!r.getImageFile().isEmpty()) {
		            r.setProfileImage(r.getImageFile().getBytes());
		        }
				String generatedPassword = PasswordUtil.generatePassword(20);
		        r.setPassword(generatedPassword);
		        result = resDao.save(r);
		        if(result > 0) {
		        	emailService.sendEmail(r.getEmail(), r.getPassword());
		        }
		        ra.addFlashAttribute("message", "Resident added successfully");
	            ra.addFlashAttribute("type", "success");
			}
	     
	    } catch (Exception e) {
	    	System.out.println(e);
	    	ra.addFlashAttribute("message", "Something went wrong");
	        ra.addFlashAttribute("type", "error");
	    }
		return "redirect:/AdminResident";
	}
	
	@PostMapping("/SaveComplaint")
	public String saveComplaint(@ModelAttribute Complaint c,RedirectAttributes ra,Model model) {
		
		try {
			if(c.getComplaintId() > 0) {
				comDao.update(c);
				ra.addFlashAttribute("message", "Complaint updated successfully");
	            ra.addFlashAttribute("type", "success");
			}else{
				comDao.save(c);
				ra.addFlashAttribute("message", "Complaint added successfully");
	            ra.addFlashAttribute("type", "success");
			}
	    } catch (Exception e) {
	    	System.out.println(e);
	    	ra.addFlashAttribute("message", "Something went wrong");
	        ra.addFlashAttribute("type", "error");
	    }
		return "redirect:/AdminComplaint";
	}
	
	@PostMapping("/SaveNotice")
	public String saveNotice(@ModelAttribute Notice n,RedirectAttributes ra,Model model) {
		
		try {
			if(n.getNoticeId() > 0) {
				noteDao.update(n);
				ra.addFlashAttribute("message", "Notice updated successfully");
	            ra.addFlashAttribute("type", "success");
			}else{
				noteDao.save(n);
				ra.addFlashAttribute("message", "Notice added successfully");
	            ra.addFlashAttribute("type", "success");
			}
	    } catch (Exception e) {
	    	System.out.println(e);
	    	ra.addFlashAttribute("message", "Something went wrong");
	        ra.addFlashAttribute("type", "error");
	    }
		return "redirect:/AdminAnnouncement";
	}
	
	@PostMapping("/SaveFacility")
	public String saveFacility(@ModelAttribute Facility f,RedirectAttributes ra,Model model) {

		try {
			if(f.getFacilityId() > 0) {
				if (!f.getImageFile().isEmpty()) {
		            f.setFacilityImage(f.getImageFile().getBytes());
		        }
				faciDao.update(f);
				ra.addFlashAttribute("message", "Facility updated successfully");
	            ra.addFlashAttribute("type", "success");
			}else{
				
				if (!f.getImageFile().isEmpty()) {
		            f.setFacilityImage(f.getImageFile().getBytes());
		        }
		       faciDao.save(f);
		       ra.addFlashAttribute("message", "Facility Added successfully");
	            ra.addFlashAttribute("type", "success");
			}
	     
	    } catch (Exception e) {
	    	System.out.println(e);
	    	ra.addFlashAttribute("message", "Something went wrong");
	        ra.addFlashAttribute("type", "error");
	    }
		return "redirect:/AdminFacilitie";
		
	}
	

}
