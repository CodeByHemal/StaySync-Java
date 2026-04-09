package com.staysync.model;

public class Notice {
	private int noticeId;
    private String subject;
    private String audience;
    private String message;
    private String noticeDate;
    private String noticeTime;
    
    public Notice(){
    	
    }
	public Notice(int noticeId, String subject, String audience, String message, String noticeDate, String noticeTime) {
		this.noticeId = noticeId;
		this.subject = subject;
		this.audience = audience;
		this.message = message;
		this.noticeDate = noticeDate;
		this.noticeTime = noticeTime;
	}
	public int getNoticeId() {
		return noticeId;
	}

	public void setNoticeId(int noticeId) {
		this.noticeId = noticeId;
	}

	public String getSubject() {
		return subject;
	}

	public void setSubject(String subject) {
		this.subject = subject;
	}

	public String getAudience() {
		return audience;
	}

	public void setAudience(String audience) {
		this.audience = audience;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public String getNoticeDate() {
		return noticeDate;
	}

	public void setNoticeDate(String noticeDate) {
		this.noticeDate = noticeDate;
	}

	public String getNoticeTime() {
		return noticeTime;
	}

	public void setNoticeTime(String noticeTime) {
		this.noticeTime = noticeTime;
	}


}
