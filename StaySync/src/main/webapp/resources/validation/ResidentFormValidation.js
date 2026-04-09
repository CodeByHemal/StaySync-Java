document.addEventListener("DOMContentLoaded", function() {

    const form = document.getElementById("residentForm");

    form.addEventListener("submit", function(event) {

        let isValid = true;

        // Safely get elements
        const fullname = document.getElementById("fullname");
        const email = document.getElementById("email");
        const phone = document.getElementById("phone");
        const flat = document.getElementById("flat");
        const wing = document.getElementById("wingblock");
        const status = document.getElementById("status");
        const role = document.getElementById("role");
        const profileImage = document.getElementById("profileImage");

        // Reset
        document.querySelectorAll(".form-control, .form-select").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // FULL NAME
        if (fullname) {
            let nameValue = fullname.value.trim();

            if (nameValue === "") {
                setError(fullname, "fullnameError", "Full name is required");
                isValid = false;
            } else if (nameValue.length < 10) {
                setError(fullname, "fullnameError", "Full name cannot be less than 10 characters");
                isValid = false;
            } else if (nameValue.length > 30) {
                setError(fullname, "fullnameError", "Full name cannot be greater than 30 characters");
                isValid = false;
            }
        }

        // EMAIL
        if (email) {
            let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (email.value.trim() === "") {
                setError(email, "emailError", "Email is required");
                isValid = false;
            } else if (!emailPattern.test(email.value.trim())) {
                setError(email, "emailError", "Enter valid email address");
                isValid = false;
            }
        }

        // PHONE
        if (phone) {
            let phonePattern = /^[0-9]{10}$/;

            if (phone.value.trim() === "") {
                setError(phone, "phoneError", "Phone number is required");
                isValid = false;
            } else if (!phonePattern.test(phone.value.trim())) {
                setError(phone, "phoneError", "Phone must be 10 digits");
                isValid = false;
            }
        }

        // FLAT
        if (flat) {
            if (flat.value.trim() === "") {
                setError(flat, "flatError", "Room number is required");
                isValid = false;
            }
        }

        // WING
        if (wing && wing.value === "") {
            setError(wing, "wingError", "Please select Block");
            isValid = false;
        }

        // STATUS
        if (status && status.value === "") {
            setError(status, "statusError", "Please select status");
            isValid = false;
        }

        // ROLE
        if (role && role.value === "") {
            setError(role, "roleError", "Please select role");
            isValid = false;
        }

        //PROFILE IMAGE


        if (profileImage) {

            const file = profileImage.files[0];

            if (!file) {
                setError(profileImage, "profileImageError", "Profile image is required");
                isValid = false;
            }
            else {


                if (file.type !== "image/png") {
                    setError(profileImage, "profileImageError", "Only PNG image is allowed");
                    isValid = false;
                }

                const maxSize = 4 * 1024 * 1024;

                if (file.size > maxSize) {
                    setError(profileImage, "profileImageError", "Image size must be less than 4MB");
                    isValid = false;
                }
            }
        }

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