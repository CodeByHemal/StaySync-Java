package com.staysync.model;

public class Visitor {

    private int requestId;
    private String visitorName;
    private String visitorPhone;
    private String residentEmail;
    private String visitDatetime;
    private String purpose;
    private String status;
    private String verificationCode;
    private String description;
    private String UnitNo;
    private String wingBlock;
    private String phone;
    private String CheckIn;
    private String CheckOut;
    

    public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	// Getters & Setters
    public String getVisitorName() {
		return visitorName;
	}
	public void setVisitorName(String visitorName) {
		this.visitorName = visitorName;
	}
	public String getVisitorPhone() {
		return visitorPhone;
	}
	public void setVisitorPhone(String visitorPhone) {
		this.visitorPhone = visitorPhone;
	}
	public String getResidentEmail() {
		return residentEmail;
	}
	public void setResidentEmail(String residentEmail) {
		this.residentEmail = residentEmail;
	}
	public String getVisitDatetime() {
		return visitDatetime;
	}
	public void setVisitDatetime(String visitDatetime) {
		this.visitDatetime = visitDatetime;
	}
	public String getPurpose() {
		return purpose;
	}
	public void setPurpose(String purpose) {
		this.purpose = purpose;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getVerificationCode() {
		return verificationCode;
	}
	public void setVerificationCode(String verificationCode) {
		this.verificationCode = verificationCode;
	}
	
	public int getRequestId() {
		return requestId;
	}
	public void setRequestId(int requestId) {
		this.requestId = requestId;
	}
	public String getUnitNo() {
		return UnitNo;
	}
	public void setUnitNo(String unitNo) {
		UnitNo = unitNo;
	}
	
	public String getWingBlock() {
		return wingBlock;
	}
	public void setWingBlock(String wingBlock) {
		this.wingBlock = wingBlock;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getCheckOut() {
		return CheckOut;
	}
	public void setCheckOut(String checkOut) {
		CheckOut = checkOut;
	}
	public String getCheckIn() {
		return CheckIn;
	}
	public void setCheckIn(String checkIn) {
		CheckIn = checkIn;
	}

}