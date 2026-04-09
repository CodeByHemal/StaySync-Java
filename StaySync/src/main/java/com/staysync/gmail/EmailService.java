package com.staysync.gmail;

public interface EmailService {
	void sendEmail(String email, String password);
	
	void sendOtpEmail(String email, String subject, String message);
}
