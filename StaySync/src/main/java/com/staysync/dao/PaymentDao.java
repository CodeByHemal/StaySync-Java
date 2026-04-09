package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Payment;

@Repository
public class PaymentDao {
	private final JdbcTemplate jdbcTemplate;

	public PaymentDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}
	public List<Payment> getAllPayments() {

	    String sql = "SELECT * FROM payments ORDER BY payment_id DESC";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Payment p = new Payment();

	        p.setPaymentId(rs.getInt("payment_id"));
	        p.setResidentName(rs.getString("resident_name"));
	        p.setUnitNo(rs.getString("unit_no"));
	        p.setPeriod(rs.getString("period"));
	        p.setAmount(rs.getDouble("amount"));
	        p.setStatus(rs.getString("status"));

	        return p;
	    });
	}
}
