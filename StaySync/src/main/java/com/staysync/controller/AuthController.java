package com.staysync.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.staysync.dao.AuthDao;
import com.staysync.dao.ResidentDao;
import com.staysync.gmail.EmailService;
import com.staysync.model.Resident;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

	private final AuthDao authDao;
	
	@Autowired
	private ResidentDao residentDao;

	@Autowired
	private EmailService emailService;

	public AuthController(AuthDao authDao) {
		this.authDao = authDao;
	}

	@GetMapping("/")
	public String login(Model model) {
//       model.addAttribute("msg", "Spring MVC Working with Maven!");
		return "auth/Login";
	}

	@GetMapping("/ForgotPassword")
	public String forgotPassword(Model model) {
		return "auth/ForgotPassword";
	}

	@PostMapping("/SendOtp")
	public String sendOtp(@RequestParam("email") String email,RedirectAttributes ra, Model model) {

	    boolean exists = residentDao.getByEmail(email);

	    if (!exists) {
	    	ra.addFlashAttribute("message", "Email Not Found.");
            ra.addFlashAttribute("type", "error");
	        return "redirect:/ForgotPassword";
	    }

	    String otp = String.valueOf((int) (Math.random() * 900000) + 100000);

	    String subject = "StaySync Password Reset OTP";
	    String message = "Your OTP for password reset is: " + otp + "\nValid for 5 minutes.";


	    if (authDao.isOtpExists(email)) {

		    emailService.sendOtpEmail(email, subject, message);
	        authDao.updateOtp(email, otp);
	        ra.addFlashAttribute("message", "Otp Update successfully");
            ra.addFlashAttribute("type", "success");
	    } else {

		    emailService.sendOtpEmail(email, subject, message);
	        authDao.insertOtp(email, otp);
	        ra.addFlashAttribute("message", "Otp Send successfully");
            ra.addFlashAttribute("type", "success");
	    }

	    model.addAttribute("email", email);

	    return "auth/VerifyOtp";
	}

	@PostMapping("/CheckOtp")
	public String checkOtp(@RequestParam("email") String email, @RequestParam("otp") String otp, Model model) {

		boolean valid = authDao.verifyOtp(email, otp);

		if (!valid) {
			model.addAttribute("error", "Invalid or expired OTP");
			model.addAttribute("email", email);
			return "auth/VerifyOtp";
		}

		model.addAttribute("email", email);

		return "auth/ChangePassword";
	}

	@GetMapping("/VerifyOtp")
	public String verifyOtp(Model model) {
		return "auth/VerifyOtp";
	}

	@GetMapping("/ChangePassword")
	public String changePassword(Model model) {
		return "auth/ChangePassword";
	}

	@PostMapping("/ResetPassword")
	public String resetPassword(@RequestParam("email") String email,RedirectAttributes ra,
	                            @RequestParam("password") String password) {

	    authDao.updatePassword(email,password);
	    ra.addFlashAttribute("message", "Password Update successfully");
        ra.addFlashAttribute("type", "success");

	    return "redirect:/";
	}
	
	@GetMapping("/ContactUs")
	public String contactUs(Model model) {
		return "auth/ContactUs";
	}

	@GetMapping("/EditProfile")
	public String editProfile(Model model) {
		return "auth/EditProfile";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {

		session.invalidate();

		return "redirect:/";
	}

	@PostMapping("/login")
	public String login(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session,RedirectAttributes ra, Model model) {

		Resident r = residentDao.login(email, password);
		

		if (r == null) {
			ra.addFlashAttribute("message", "Invalid email or password");
	        ra.addFlashAttribute("type", "error");
			return "redirect:/";
		}
		String status = r.getStatus();
		if ("Inactive".equalsIgnoreCase(status)) {
		    ra.addFlashAttribute("message", "Account is Inactive, Please contact admin");
		    ra.addFlashAttribute("type", "error");
		    return "redirect:/";
		}
			session.setAttribute("userId", r.getId());
			session.setAttribute("name", r.getFullname());
			session.setAttribute("email", r.getEmail());
			session.setAttribute("role", r.getRole());
			session.setAttribute("profile", r.getBase64Image());

		if (r.getRole().equalsIgnoreCase("Admin")) {
			
			ra.addFlashAttribute("message", r.getFullname()+" login successfully");
            ra.addFlashAttribute("type", "success");
            return "redirect:/AdminDashboard";
			
		} else if (r.getRole().equalsIgnoreCase("Resident")) {
			
			ra.addFlashAttribute("message", r.getFullname()+" login successfully");
            ra.addFlashAttribute("type", "success");
            return "redirect:/UserDashboard";
		} else if (r.getRole().equalsIgnoreCase("Security")) {
			
			ra.addFlashAttribute("message", r.getFullname()+" login successfully.");
            ra.addFlashAttribute("type", "success");
            return "redirect:/SecurityDashboard";
		}

		return "auth/Login";
	}

}
