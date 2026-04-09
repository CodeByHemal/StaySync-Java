package com.staysync.model;

public class Complaint {

	private int complaintId;
	private String residentEmail;
	private String complaintType;
	private String subject;
	private String description;
	private String status;
	private String created_at;

	public String getCreated_at() {
		return created_at;
	}

	public void setCreated_at(String created_at) {
		this.created_at = created_at;
	}

	public Complaint() {

	}

	public Complaint(int complaintId, String residentEmail, String complaintType, String subject, String description,
			String status) {
		super();
		this.complaintId = complaintId;
		this.residentEmail = residentEmail;
		this.complaintType = complaintType;
		this.subject = subject;
		this.description = description;
		this.status = status;
	}

	public int getComplaintId() {
		return complaintId;
	}

	public void setComplaintId(int complaintId) {
		this.complaintId = complaintId;
	}

	public String getResidentEmail() {
		return residentEmail;
	}

	public void setResidentEmail(String residentEmail) {
		this.residentEmail = residentEmail;
	}

	public String getComplaintType() {
		return complaintType;
	}

	public void setComplaintType(String complaintType) {
		this.complaintType = complaintType;
	}

	public String getSubject() {
		return subject;
	}

	public void setSubject(String subject) {
		this.subject = subject;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
}
