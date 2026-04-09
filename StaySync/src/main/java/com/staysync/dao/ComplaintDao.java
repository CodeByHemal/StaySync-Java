package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Complaint;

@Repository
public class ComplaintDao {

	private final JdbcTemplate jdbcTemplate;

	public ComplaintDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public void save(Complaint c) {

		String sql = "INSERT INTO complaint (resident_email,complaint_type, subject, description, status) VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, 
				c.getResidentEmail(),
				c.getComplaintType(), 
				c.getSubject(), 
				c.getDescription(), 
				c.getStatus());
	}
	
	public Complaint getById(int id) {
		
		String sql = "select * from complaint where complaint_id=?";
		
		return jdbcTemplate.queryForObject(sql, (rs,rowNum)->
		{
			Complaint c = new Complaint();
			c.setComplaintId(rs.getInt("complaint_id"));
			c.setResidentEmail(rs.getString("resident_email"));
			c.setComplaintType(rs.getString("complaint_type"));
			c.setSubject(rs.getString("subject"));
			c.setDescription(rs.getString("description"));
			c.setStatus(rs.getString("status"));
			c.setCreated_at(rs.getString("created_at"));
			return c;
		},id);
	}
	
	public List<Complaint> getAll() {

		return jdbcTemplate.query("SELECT * FROM complaint ORDER BY created_at DESC", (rs, rowNum) -> {

			Complaint c = new Complaint();
			c.setComplaintId(rs.getInt("complaint_id"));
			c.setResidentEmail(rs.getString("resident_email"));
			c.setComplaintType(rs.getString("complaint_type"));
			c.setSubject(rs.getString("subject"));
			c.setDescription(rs.getString("description"));
			c.setStatus(rs.getString("status"));
			c.setCreated_at(rs.getString("created_at"));
			
			return c;
		});
	}

	public void update(Complaint c) {

		String sql = "UPDATE complaint SET complaint_type=?,subject=?,description=?,status=? WHERE complaint_id = ?";

		jdbcTemplate.update(sql,
				c.getComplaintType(),
				c.getSubject(),
				c.getDescription(),
				c.getStatus(),
				c.getComplaintId());

	}
	
	public List<Complaint> getByEmail(String email) {
	    
		return jdbcTemplate.query("SELECT * FROM complaint WHERE resident_email = ?", (rs, rowNum) -> {

			Complaint c = new Complaint();

	        c.setComplaintId(rs.getInt("complaint_id"));
	        c.setResidentEmail(rs.getString("resident_email"));
	        c.setComplaintType(rs.getString("complaint_type"));
	        c.setSubject(rs.getString("subject"));
	        c.setDescription(rs.getString("description"));
	        c.setStatus(rs.getString("status"));
	        c.setCreated_at(rs.getString("created_at"));
			
			return c;
		},email);
	}
	
	public List<Complaint> searchComplaint(String keyword) {

	    String sql = "SELECT * FROM complaint WHERE complaint_type LIKE ? OR subject LIKE ? OR description LIKE ?";

	    String searchKey = "%" + keyword + "%";

	    return jdbcTemplate.query(sql,
	            (rs, rowNum) -> {
	                Complaint c = new Complaint();
	                c.setComplaintId(rs.getInt("complaint_id"));
	                c.setResidentEmail(rs.getString("resident_email"));
	                c.setComplaintType(rs.getString("complaint_type"));
	                c.setSubject(rs.getString("subject"));
	                c.setDescription(rs.getString("description"));
	                c.setStatus(rs.getString("status"));
	                return c;
	            },
	            searchKey, searchKey, searchKey
	    );
	}
	
	public Complaint getLatestComplaint(String email) {

	    String sql = "SELECT * FROM complaint WHERE resident_email=? ORDER BY complaint_id DESC LIMIT 1";

	    List<Complaint> list = jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Complaint c = new Complaint();

	        c.setComplaintId(rs.getInt("complaint_id"));
	        c.setResidentEmail(rs.getString("resident_email"));
	        c.setComplaintType(rs.getString("complaint_type"));
	        c.setSubject(rs.getString("subject"));
	        c.setDescription(rs.getString("description"));
	        c.setStatus(rs.getString("status"));

	        return c;

	    }, email);

	    return list.isEmpty() ? null : list.get(0);
	}
	
	
	public int getActiveComplaints(String email) {

	    String sql = "SELECT COUNT(*) FROM complaint WHERE resident_email=? AND status IN ('Pending','In Progress')";

	    return jdbcTemplate.queryForObject(sql, Integer.class, email);
	}
}
