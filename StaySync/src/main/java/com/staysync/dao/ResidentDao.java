package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Resident;

@Repository
public class ResidentDao {
	private final JdbcTemplate jdbcTemplate;
	
	public ResidentDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}
	
	public List<Resident> getAll() {
		return jdbcTemplate.query("select * from resident", (rs, rowNum) -> {
			Resident r = new Resident();
			r.setId(rs.getInt("resident_id"));
			r.setFullname(rs.getString("full_name"));
			r.setEmail(rs.getString("email"));
			r.setWingblock(rs.getString("wing_block"));
			r.setFlatenumber(rs.getString("flat_number"));
			r.setRole(rs.getString("role"));
			r.setStatus(rs.getString("status"));
			return r;
		});
	}
	
	public Resident getById(int id) {
		String sql = "select * from resident where resident_id=?";
		return jdbcTemplate.queryForObject(sql, (rs,rowNum)->
		{
			Resident r = new Resident();
			r.setId(rs.getInt("resident_id"));
			r.setFullname(rs.getString("full_name"));
			r.setEmail(rs.getString("email"));
			r.setPhonenumber(rs.getString("phone_number"));
			r.setWingblock(rs.getString("wing_block"));
			r.setFlatenumber(rs.getString("flat_number"));
			r.setRole(rs.getString("role"));
			r.setStatus(rs.getString("status"));
			r.setProfileImage(rs.getBytes("profile_image"));
			return r;
		},id);
	}
	
	public int save(Resident r) {
		String sql = "insert into resident(full_name,email,phone_number,flat_number,wing_block,status,role,profile_image,password) values (?,?,?,?,?,?,?,?,?)";
		int res = jdbcTemplate.update(sql,
				r.getFullname(),
				r.getEmail(),
				r.getPhonenumber(),
				r.getFlatenumber(),
				r.getWingblock(),
				r.getStatus(),
				r.getRole(),
				r.getProfileImage(),
				r.getPassword());
		
		return res;
	}
	
	public void update(Resident r) {
		if(!r.getImageFile().isEmpty()) {
			String sql = "UPDATE resident SET full_name=?,phone_number=?,flat_number=?,wing_block=?,status=?,role=?,profile_image=? WHERE resident_id = ?";
			jdbcTemplate.update(sql,
					r.getFullname(),
					r.getPhonenumber(),
					r.getFlatenumber(),
					r.getWingblock(),
					r.getStatus(),
					r.getRole(),
					r.getProfileImage(),
					r.getId());
		}else {
			String sql = "UPDATE resident SET full_name=?,phone_number=?,flat_number=?,wing_block=?,status=?,role=? WHERE resident_id = ?";
			jdbcTemplate.update(sql,
					r.getFullname(),
					r.getPhonenumber(),
					r.getFlatenumber(),
					r.getWingblock(),
					r.getStatus(),
					r.getRole(),
					r.getId()
					);
		}
		
	}
	
	
	public Resident login(String email,String password){

		String sql = "select * from resident where email=? and password=?";

		List<Resident> list = jdbcTemplate.query(sql,(rs,rowNum)->{

			Resident r = new Resident();
			r.setId(rs.getInt("resident_id"));
			r.setFullname(rs.getString("full_name"));
			r.setEmail(rs.getString("email"));
			r.setRole(rs.getString("role"));
			r.setStatus(rs.getString("status"));
			r.setProfileImage(rs.getBytes("profile_image"));

			return r;

		},email,password);

		return list.isEmpty() ? null:list.get(0);
	}
	
	public boolean getByEmail(String email) {

	    String sql = "SELECT COUNT(*) FROM resident WHERE email=? AND status='ACTIVE'";

	    Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);

	    return count != null && count > 0;
	}
	
	
	 // Total Residents
    public int getTotalResidents() {
        String sql = "SELECT COUNT(*) FROM resident WHERE role='Resident'";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }
    
    public int getTotalSecurity() {
        String sql = "SELECT COUNT(*) FROM resident WHERE role='Security'";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    // Total Visitors
    public int getTotalVisitors() {
        String sql = "SELECT COUNT(*) FROM visitor_request";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    // Total Complaints
    public int getTotalComplaints() {
        String sql = "SELECT COUNT(*) FROM complaint";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }
    
    public int getActiveUsersCount() {
        String sql = "SELECT COUNT(*) FROM resident WHERE status = 'Active'";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    public int getInactiveUsersCount() {
        String sql = "SELECT COUNT(*) FROM resident WHERE status = 'Inactive'";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }
    
    public List<Resident> searchUsers(String keyword) {

        String sql = "SELECT * FROM Resident WHERE full_name LIKE ? OR email LIKE ? OR flat_number LIKE ?";

        String searchKey = "%" + keyword + "%";

        return jdbcTemplate.query(sql,
                (rs, rowNum) -> {
                    Resident u = new Resident();
                    u.setId(rs.getInt("resident_id"));
                    u.setFullname(rs.getString("full_name"));
                    u.setEmail(rs.getString("email"));
                    u.setFlatenumber(rs.getString("flat_number"));
                    u.setWingblock(rs.getString("wing_block"));
                    u.setRole(rs.getString("role"));
                    u.setStatus(rs.getString("status"));
                    return u;
                },
                searchKey, searchKey, searchKey   // ✅ varargs (no Object[])
        );
    }
}
