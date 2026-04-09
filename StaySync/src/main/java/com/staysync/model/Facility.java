package com.staysync.model;

import java.util.Base64;

import org.springframework.web.multipart.MultipartFile;

public class Facility {
	private int facilityId;
	private String facilityName;
	private String description;
	private String bookingType;
	private String slotTime;
	private int capacity;
	private double fee;
	private MultipartFile imageFile;
	private byte[] facilityImage;

	public Facility() {

	}

	public Facility(int facilityId, String facilityName, String description, String bookingType, String slotTime,
			int capacity, double fee) {
		this.facilityId = facilityId;
		this.facilityName = facilityName;
		this.description = description;
		this.bookingType = bookingType;
		this.slotTime = slotTime;
		this.capacity = capacity;
		this.fee = fee;
	}

	public int getFacilityId() {
		return facilityId;
	}

	public void setFacilityId(int facilityId) {
		this.facilityId = facilityId;
	}

	public String getFacilityName() {
		return facilityName;
	}

	public void setFacilityName(String facilityName) {
		this.facilityName = facilityName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getBookingType() {
		return bookingType;
	}

	public void setBookingType(String bookingType) {
		this.bookingType = bookingType;
	}

	public String getSlotTime() {
		return slotTime;
	}

	public void setSlotTime(String slotTime) {
		this.slotTime = slotTime;
	}

	public int getCapacity() {
		return capacity;
	}

	public void setCapacity(int capacity) {
		this.capacity = capacity;
	}

	public double getFee() {
		return fee;
	}

	public void setFee(double fee) {
		this.fee = fee;
	}

	public MultipartFile getImageFile() {
        return imageFile;
    }

    public void setImageFile(MultipartFile imageFile) {
        this.imageFile = imageFile;
    }

    public byte[] getFacilityImage() {
        return facilityImage;
    }

    public void setFacilityImage(byte[] facilityImage) {
        this.facilityImage = facilityImage;
    }
    
 // Convert image to Base64
    public String getBase64Image() {
        if (facilityImage != null) {
            return Base64.getEncoder().encodeToString(facilityImage);
        }
        return null;
    }

}
