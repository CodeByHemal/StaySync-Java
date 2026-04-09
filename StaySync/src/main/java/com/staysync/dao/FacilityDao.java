package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Facility;

@Repository
public class FacilityDao {

	private final JdbcTemplate jdbcTemplate;

	public FacilityDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// Get All Facilities
	public List<Facility> getAll() {

		return jdbcTemplate.query("select * from facility", (rs, rowNum) -> {

			Facility f = new Facility();

			f.setFacilityId(rs.getInt("facility_id"));
			f.setFacilityName(rs.getString("facility_name"));
			f.setDescription(rs.getString("description"));
			f.setBookingType(rs.getString("booking_type"));
			f.setSlotTime(rs.getString("slot_time"));
			f.setCapacity(rs.getInt("capacity"));
			f.setFee(rs.getDouble("fee"));
			f.setFacilityImage(rs.getBytes("facility_image"));

			return f;
		});
	}

	// Get Facility By ID
	public Facility getById(int id) {

		String sql = "select * from facility where facility_id=?";

		return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {

			Facility f = new Facility();

			f.setFacilityId(rs.getInt("facility_id"));
			f.setFacilityName(rs.getString("facility_name"));
			f.setDescription(rs.getString("description"));
			f.setBookingType(rs.getString("booking_type"));
			f.setSlotTime(rs.getString("slot_time"));
			f.setCapacity(rs.getInt("capacity"));
			f.setFee(rs.getDouble("fee"));
			f.setFacilityImage(rs.getBytes("facility_image"));

			return f;

		}, id);
	}

	// Save Facility
	public void save(Facility f) {

		String sql = "insert into facility(facility_name,description,booking_type,slot_time,capacity,fee,facility_image) values (?,?,?,?,?,?,?)";

		jdbcTemplate.update(sql,
				f.getFacilityName(),
				f.getDescription(),
				f.getBookingType(),
				f.getSlotTime(),
				f.getCapacity(),
				f.getFee(),
				f.getFacilityImage());
	}

	// Update Facility
	public void update(Facility f) {

		if (!f.getImageFile().isEmpty()) {

			String sql = "UPDATE facility SET facility_name=?,description=?,booking_type=?,slot_time=?,capacity=?,fee=?,facility_image=? WHERE facility_id=?";

			jdbcTemplate.update(sql,
					f.getFacilityName(),
					f.getDescription(),
					f.getBookingType(),
					f.getSlotTime(),
					f.getCapacity(),
					f.getFee(),
					f.getFacilityImage(),
					f.getFacilityId());

		} else {

			String sql = "UPDATE facility SET facility_name=?,description=?,booking_type=?,slot_time=?,capacity=?,fee=? WHERE facility_id=?";

			jdbcTemplate.update(sql,
					f.getFacilityName(),
					f.getDescription(),
					f.getBookingType(),
					f.getSlotTime(),
					f.getCapacity(),
					f.getFee(),
					f.getFacilityId());
		}
	}
	
	 public void saveBooking(int facilityId, String email, String date, String slot) {

	        String sql = "INSERT INTO facility_booking (facility_id, resident_email, booking_date, slot_time, status) VALUES (?, ?, ?, ?, ?)";

	        jdbcTemplate.update(sql, facilityId, email, date, slot, "Booked");
	    }

	    // Check already booked
	    public boolean isBooked(int facilityId, String email) {

	        String sql = "SELECT COUNT(*) FROM facility_booking WHERE facility_id=? AND resident_email=?";

	        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, facilityId, email);

	        return count != null && count > 0;
	    }

	    // Get booked facility ids for user
	    public List<Integer> getBookedFacilityIds(String email) {

	        String sql = "SELECT facility_id FROM facility_booking WHERE resident_email=?";

	        return jdbcTemplate.query(sql, (rs, rowNum) -> rs.getInt("facility_id"), email);
	    }
	    
	 // Total Facilities
	    public int getTotalFacilities() {
	        String sql = "SELECT COUNT(*) FROM facility";
	        return jdbcTemplate.queryForObject(sql, Integer.class);
	    }
	    
	 // Total Bookings
	    public int getTotalBookedFacilities() {
	        String sql = "SELECT COUNT(*) FROM facility_booking";
	        return jdbcTemplate.queryForObject(sql, Integer.class);
	    }

	    
		public int getTotalFacilityBookings(String email) {

		    String sql = "SELECT COUNT(*) FROM facility_booking WHERE resident_email=?";

		    return jdbcTemplate.queryForObject(sql, Integer.class, email);
		}
}