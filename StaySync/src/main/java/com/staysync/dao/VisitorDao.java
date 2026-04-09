package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Visitor;

@Repository
public class VisitorDao {

	private final JdbcTemplate jdbcTemplate;

	public VisitorDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// SAVE REQUEST
	public void save(Visitor v) {

		String sql = "insert into visitor_request (visitor_name,visitor_phone,resident_email,visit_datetime,purpose,description,status) values (?,?,?,?,?,?,?)";

		jdbcTemplate.update(sql, v.getVisitorName(), v.getVisitorPhone(), v.getResidentEmail(), v.getVisitDatetime(),
				v.getPurpose(), v.getDescription(), "Pending");
	}

	public List<Visitor> getByEmail(String email) {

		String sql = "SELECT * FROM visitor_request WHERE resident_email=? ORDER BY visit_datetime DESC";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {

			Visitor v = new Visitor();

			v.setRequestId(rs.getInt("request_id"));
			v.setVisitorName(rs.getString("visitor_name"));
			v.setVisitorPhone(rs.getString("visitor_phone"));
			v.setResidentEmail(rs.getString("resident_email"));
			v.setVisitDatetime(rs.getString("visit_datetime"));
			v.setPurpose(rs.getString("purpose"));
			v.setDescription(rs.getString("description"));
			v.setStatus(rs.getString("status"));
			v.setVerificationCode(rs.getString("verification_code"));

			return v;

		}, email);
	}

	public List<Visitor> getAll() {

		return jdbcTemplate.query("SELECT * FROM visitor_request", (rs, rowNum) -> {

			Visitor v = new Visitor();
			v.setRequestId(rs.getInt("request_id"));
			v.setVisitorName(rs.getString("visitor_name"));
			v.setVisitorPhone(rs.getString("visitor_phone"));
			v.setResidentEmail(rs.getString("resident_email"));
			v.setVisitDatetime(rs.getString("visit_datetime"));
			v.setPurpose(rs.getString("purpose"));
			v.setDescription(rs.getString("description"));
			v.setStatus(rs.getString("status"));
			v.setVerificationCode(rs.getString("verification_code"));

			return v;
		});
	}

	public List<Visitor> getActiveVisitors() {

		String sql = "SELECT vr.*, r.flat_number, r.wing_block " + "FROM visitor_request vr "
				+ "JOIN resident r ON vr.resident_email = r.email " + "WHERE vr.status IN (?, ?)";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {
			Visitor v = new Visitor();
			v.setRequestId(rs.getInt("request_id"));
			v.setVisitorName(rs.getString("visitor_name"));
			v.setPurpose(rs.getString("purpose"));
			v.setWingBlock(rs.getString("wing_block"));
			v.setUnitNo(rs.getString("flat_number"));
			v.setVisitDatetime(rs.getString("visit_datetime"));// from resident table
			v.setStatus(rs.getString("status"));
			return v;
		}, "Approved", "Check In");
	}

	public List<Visitor> getByCode(String code) {
		
		return jdbcTemplate.query("SELECT * FROM visitor_request WHERE verification_code = ?", (rs, rowNum) -> {

			Visitor v = new Visitor();
			v.setRequestId(rs.getInt("request_id"));
			v.setVisitorName(rs.getString("visitor_name"));
			v.setPhone(rs.getString("visitor_phone"));

			return v;
		}, code);

	}

	public void updateStatus(int id, String status) {
		if(status.equals("Approved")) {	
			String code = generateCode();
			String sql = "UPDATE visitor_request SET status=?,verification_code=?, check_in = NOW() WHERE request_id=?";
			jdbcTemplate.update(sql, status,code, id);
		}else {
			String sql = "UPDATE visitor_request SET status=?, check_in = NOW() WHERE request_id=?";
			jdbcTemplate.update(sql, status, id);	
		}
		

	}

	public void checkout(int id,String status) {

		String sql = "UPDATE visitor_request SET  status= ?,check_out = NOW() WHERE request_id=? ";

        jdbcTemplate.update(sql, status, id);
    }

	public String generateCode() {
		int num = (int) (Math.random() * 9000000) + 1000000;
		return String.valueOf(num);
	}
	
	public List<Visitor> getAllVisitors() {

	    String sql = "SELECT * FROM visitor_request ORDER BY visit_datetime DESC";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Visitor v = new Visitor();

	        v.setRequestId(rs.getInt("request_id"));
	        v.setVisitorName(rs.getString("visitor_name"));
	        v.setVisitorPhone(rs.getString("visitor_phone"));
	        v.setResidentEmail(rs.getString("resident_email"));
	        v.setVisitDatetime(rs.getString("visit_datetime"));
	        v.setPurpose(rs.getString("purpose"));
	        v.setStatus(rs.getString("status"));
	        v.setVerificationCode(rs.getString("verification_code"));
	        v.setDescription(rs.getString("description"));
	        v.setCheckIn(rs.getString("check_in"));
	        v.setCheckOut(rs.getString("check_out"));

	        return v;
	    });
	}
	
	public int getPendingVisitors(String email) {

	    String sql = "SELECT COUNT(*) FROM visitor_request WHERE resident_email=? AND status='Pending'";

	    return jdbcTemplate.queryForObject(sql, Integer.class, email);
	}
	

	public int getPendingVisitorsCount() {
	    String sql = "SELECT COUNT(*) FROM visitor_request WHERE status = 'Approved'";
	    return jdbcTemplate.queryForObject(sql, Integer.class);
	}
	
	public int getCheckInVisitorsCount() {
	    String sql = "SELECT COUNT(*) FROM visitor_request WHERE check_in IS NOT NULL";
	    return jdbcTemplate.queryForObject(sql, Integer.class);
	}
	
	public int getCheckOutVisitorsCount() {
	    String sql = "SELECT COUNT(*) FROM visitor_request WHERE check_out IS NOT NULL";
	    return jdbcTemplate.queryForObject(sql, Integer.class);
	}

	
	
}
