package com.staysync.gmail;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailServiceImplement implements EmailService{
	
	@Autowired
	private JavaMailSender mailSender;

	@Override
	public void sendEmail(String email, String password) {
		SimpleMailMessage message = new SimpleMailMessage();
		message.setTo(email);
		message.setSubject("Your Account Credentials - StaySync");
		String loginUrl = "http://localhost:8082/StaySync/";

	    String text =
	            "Dear Resident,\n\n" +
	            "Your account has been successfully created in the StaySync Management System.\n\n" +
	            "Please find your login credentials below:\n\n" +
	            "-----------------------------------------\n" +
	            "Login Email : " + email + "\n" +
	            "Password     : " + password + "\n" +
	            "-----------------------------------------\n\n" +
	            "Login here:\n" +
	            loginUrl + "\n\n" +
	            "For security reasons, we strongly recommend that you change your password after your first login.\n\n" +
	            "If you did not request this account, please contact the administrator immediately.\n\n" +
	            "Best Regards,\n" +
	            "StaySync Team";
	    message.setText(text);
		message.setFrom("hrasiya212@rku.ac.in");
		mailSender.send(message);
	}
	
	@Override
	public void sendOtpEmail(String email, String subject, String otpMessage) {
		SimpleMailMessage message = new SimpleMailMessage();
		message.setTo(email);
		message.setSubject(subject);
	    message.setText(otpMessage);
		message.setFrom("hrasiya212@rku.ac.in");
		mailSender.send(message);
	}

}
