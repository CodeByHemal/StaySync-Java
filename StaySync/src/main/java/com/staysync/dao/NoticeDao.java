package com.staysync.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.staysync.model.Notice;

@Repository
public class NoticeDao {

	private final JdbcTemplate jdbcTemplate;

	public NoticeDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// SAVE NOTICE
	public void save(Notice n) {

		String sql = "INSERT INTO notice (subject, audience, message, notice_date, notice_time) VALUES (?, ?, ?, ?, ?)";

		jdbcTemplate.update(sql,
				n.getSubject(),
				n.getAudience(),
				n.getMessage(),
				n.getNoticeDate(),
				n.getNoticeTime());
	}

	
	// GET NOTICE BY ID
	public Notice getById(int id) {

		String sql = "SELECT * FROM notice WHERE notice_id=?";

		return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {

			Notice n = new Notice();

			n.setNoticeId(rs.getInt("notice_id"));
			n.setSubject(rs.getString("subject"));
			n.setAudience(rs.getString("audience"));
			n.setMessage(rs.getString("message"));
			n.setNoticeDate(rs.getString("notice_date"));
			n.setNoticeTime(rs.getString("notice_time"));

			return n;

		}, id);
	}
	
	public List<Notice> getByUser() {

	    String sql = "SELECT * FROM notice WHERE audience = 'Resident'";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Notice n = new Notice();

	        n.setNoticeId(rs.getInt("notice_id"));
	        n.setSubject(rs.getString("subject"));
	        n.setAudience(rs.getString("audience"));
	        n.setMessage(rs.getString("message"));
	        n.setNoticeDate(rs.getString("notice_date"));
	        n.setNoticeTime(rs.getString("notice_time"));

	        return n;
	    });
	}

	
	// GET ALL NOTICES
	public List<Notice> getAll() {

		return jdbcTemplate.query("SELECT * FROM notice ORDER BY notice_date DESC", (rs, rowNum) -> {

			Notice n = new Notice();

			n.setNoticeId(rs.getInt("notice_id"));
			n.setSubject(rs.getString("subject"));
			n.setAudience(rs.getString("audience"));
			n.setMessage(rs.getString("message"));
			n.setNoticeDate(rs.getString("notice_date"));
			n.setNoticeTime(rs.getString("notice_time"));

			return n;
		});
	}

	
	// UPDATE NOTICE
	public void update(Notice n) {

		String sql = "UPDATE notice SET subject=?, audience=?, message=?, notice_date=?, notice_time=? WHERE notice_id=?";

		jdbcTemplate.update(sql,
				n.getSubject(),
				n.getAudience(),
				n.getMessage(),
				n.getNoticeDate(),
				n.getNoticeTime(),
				n.getNoticeId());
	}

	
	// DELETE NOTICE
	public void delete(int id) {

		String sql = "DELETE FROM notice WHERE notice_id=?";

		jdbcTemplate.update(sql, id);
	}
	
	public List<Notice> getByAudience(String audience) {

	    String sql = "SELECT * FROM notice WHERE audience=? ORDER BY notice_date DESC, notice_time DESC";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Notice n = new Notice();
	        n.setNoticeId(rs.getInt("notice_id"));
	        n.setSubject(rs.getString("subject"));
	        n.setAudience(rs.getString("audience"));
	        n.setMessage(rs.getString("message"));
	        n.setNoticeDate(rs.getString("notice_date"));
	        n.setNoticeTime(rs.getString("notice_time"));

	        return n;

	    }, audience);
	}
	
	public List<Notice> searchByAudience(String audience, String search) {

	    String sql = "SELECT * FROM notice WHERE audience=? AND (subject LIKE ? OR message LIKE ?) ORDER BY notice_date DESC, notice_time DESC";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Notice n = new Notice();
	        n.setNoticeId(rs.getInt("notice_id"));
	        n.setSubject(rs.getString("subject"));
	        n.setAudience(rs.getString("audience"));
	        n.setMessage(rs.getString("message"));
	        n.setNoticeDate(rs.getString("notice_date"));
	        n.setNoticeTime(rs.getString("notice_time"));

	        return n;

	    }, audience, "%" + search + "%", "%" + search + "%");
	}
	
	public List<Notice> searchNotice(String keyword) {

	    String sql = "SELECT * FROM notice WHERE subject LIKE ? OR message LIKE ? OR audience LIKE ? ORDER BY notice_date DESC, notice_time DESC";

	    String key = "%" + keyword + "%";

	    return jdbcTemplate.query(sql, (rs, rowNum) -> {

	        Notice n = new Notice();

	        n.setNoticeId(rs.getInt("notice_id"));
	        n.setSubject(rs.getString("subject"));
	        n.setMessage(rs.getString("message"));
	        n.setAudience(rs.getString("audience"));
	        n.setNoticeDate(rs.getString("notice_date"));
	        n.setNoticeTime(rs.getString("notice_time"));

	        return n;

	    }, key, key, key);
	}
}