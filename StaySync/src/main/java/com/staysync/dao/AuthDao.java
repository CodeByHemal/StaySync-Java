package com.staysync.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class AuthDao {
	
	private final JdbcTemplate jdbcTemplate;

	public AuthDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}
	
	public void saveOtp(String email, String otp) {

	    String sql = "INSERT INTO password_otp(email,otp,expiry_time) VALUES(?,?,DATE_ADD(NOW(),INTERVAL 5 MINUTE))";

	    jdbcTemplate.update(sql,email,otp);
	}
	
	public boolean verifyOtp(String email, String otp) {

	    String sql = "SELECT COUNT(*) FROM password_otp WHERE email=? AND otp=? AND expiry_time > NOW()";

	    Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email, otp);

	    return count != null && count > 0;
	}
	
	public boolean updatePassword(String email, String password) {

	    String sql = "UPDATE resident SET password=? WHERE email=?";

	    int rows = jdbcTemplate.update(sql, password, email);

	    return rows > 0;
	}
	
	public boolean isOtpExists(String email) {
	    String sql = "SELECT COUNT(*) FROM password_otp WHERE email=?";
	    Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
	    return count != null && count > 0;
	}
	
	public void updateOtp(String email, String otp) {

	    String sql = "UPDATE password_otp SET otp=?, expiry_time=DATE_ADD(NOW(), INTERVAL 5 MINUTE) WHERE email=?";

	    jdbcTemplate.update(sql, otp, email);
	}
	
	public void insertOtp(String email, String otp) {

	    String sql = "INSERT INTO password_otp (email, otp, expiry_time) VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 5 MINUTE))";

	    jdbcTemplate.update(sql, email, otp);
	}
}
