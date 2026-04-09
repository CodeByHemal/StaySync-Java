package com.staysync.model;

import java.util.Base64;

import org.springframework.web.multipart.MultipartFile;

public class Resident {

	private int id;
	private String fullname;
	private String email;
	private String password;
	private String phonenumber;
	private String flatenumber;
	private String wingblock;
	private String status;
	private String role;
	private MultipartFile imageFile;
	private byte[] profileImage;
	
	public Resident() {
		
	}
	
	public Resident(String fullname, String email, String phonenumber, String flatenumber, String wingblock,
			String status, String role) {
		this.fullname = fullname;
		this.email = email;
		this.phonenumber = phonenumber;
		this.flatenumber = flatenumber;
		this.wingblock = wingblock;
		this.status = status;
		this.role = role;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFullname() {
		return fullname;
	}

	public void setFullname(String fullname) {
		this.fullname = fullname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhonenumber() {
		return phonenumber;
	}

	public void setPhonenumber(String phonenumber) {
		this.phonenumber = phonenumber;
	}

	public String getFlatenumber() {
		return flatenumber;
	}

	public void setFlatenumber(String flatenumber) {
		this.flatenumber = flatenumber;
	}

	public String getWingblock() {
		return wingblock;
	}

	public void setWingblock(String wingblock) {
		this.wingblock = wingblock;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}
	
	public MultipartFile getImageFile() {
        return imageFile;
    }

    public void setImageFile(MultipartFile imageFile) {
        this.imageFile = imageFile;
    }

    public byte[] getProfileImage() {
        return profileImage;
    }

    public void setProfileImage(byte[] profileImage) {
        this.profileImage = profileImage;
    }

	@Override
	public String toString() {
		return "User [id=" + id + ", name=" + fullname + ", email=" + email + ", phonenumber="+phonenumber
				+", flatenumber="+flatenumber+ ", wingblock="+wingblock+", status="+status+", role="+role +"]";
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	// Convert image to Base64
    public String getBase64Image() {
        if (profileImage != null) {
            return Base64.getEncoder().encodeToString(profileImage);
        }
        return null;
    }

}
