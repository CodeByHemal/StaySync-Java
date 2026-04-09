document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("facilityForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const name = document.getElementById("facilityName");
        const desc = document.getElementById("description");
        const booking = document.getElementById("bookingType");
        const slot = document.getElementById("slotTime");
        const capacity = document.getElementById("capacity");
        const fee = document.getElementById("fee");
        const image = document.getElementById("imageFile");

        // Reset
        document.querySelectorAll(".form-control, .form-select").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 FACILITY NAME
        if (name) {
            let value = name.value.trim();

            if (value === "") {
                setError(name, "nameError", "Facility name is required");
                isValid = false;
            } else if (value.length < 3) {
                setError(name, "nameError", "Minimum 3 characters required");
                isValid = false;
            } else if (value.length > 50) {
                setError(name, "nameError", "Maximum 50 characters allowed");
                isValid = false;
            }
        }

        // 🔹 DESCRIPTION
        if (desc) {
            let value = desc.value.trim();

            if (value === "") {
                setError(desc, "descError", "Description is required");
                isValid = false;
            } else if (value.length < 5) {
                setError(desc, "descError", "Minimum 5 characters required");
                isValid = false;
            }
        }

        // 🔹 BOOKING TYPE
        if (booking && booking.value === "") {
            setError(booking, "bookingError", "Select booking type");
            isValid = false;
        }

        // 🔹 SLOT
        if (slot && slot.value === "") {
            setError(slot, "slotError", "Select slot time");
            isValid = false;
        }

        // 🔹 CAPACITY
        if (capacity) {
            let value = capacity.value.trim();

            if (value === "") {
                setError(capacity, "capacityError", "Capacity required");
                isValid = false;
            } else if (value <= 0) {
                setError(capacity, "capacityError", "Must be greater than 0");
                isValid = false;
            }
        }

        // 🔹 FEE (only if Paid)
        if (booking && booking.value === "Paid") {
            if (fee.value.trim() === "") {
                setError(fee, "feeError", "Fee required for paid facility");
                isValid = false;
            } else if (isNaN(fee.value) || fee.value < 0) {
                setError(fee, "feeError", "Enter valid amount");
                isValid = false;
            }
        }

        // 🔹 IMAGE
        if (image) {
            const file = image.files[0];

            if (file) {
                const allowedTypes = ["image/png", "image/jpeg", "image/jpg"];

                if (!allowedTypes.includes(file.type)) {
                    setError(image, "imageError", "Only JPG, JPEG, PNG allowed");
                    isValid = false;
                }

                const maxSize = 4 * 1024 * 1024;

                if (file.size > maxSize) {
                    setError(image, "imageError", "Max size 4MB");
                    isValid = false;
                }
            }else{
				setError(image, "imageError", "Image not Selected");
				                isValid = false;
			}
        }

        // ❌ STOP SUBMIT
        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();
            return false;
        }

    });

    function setError(element, errorId, message) {
        element.classList.add("is-invalid");
        const errorElement = document.getElementById(errorId);
        if (errorElement) {
            errorElement.innerText = message;
        }
    }

});