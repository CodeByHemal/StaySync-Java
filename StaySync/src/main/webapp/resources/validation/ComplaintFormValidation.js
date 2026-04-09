document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("complaintForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        // Get elements
        const email = document.getElementById("residentEmail");
        const type = document.getElementById("complaintType");
        const subject = document.getElementById("subject");
        const status = document.getElementById("status");
        const description = document.getElementById("description");

        // Reset
        document.querySelectorAll(".form-control, .form-select").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 EMAIL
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

        // 🔹 COMPLAINT TYPE
        if (type && type.value === "") {
            setError(type, "typeError", "Please select complaint type");
            isValid = false;
        }

        // 🔹 SUBJECT
        if (subject) {
            let value = subject.value.trim();

            if (value === "") {
                setError(subject, "subjectError", "Subject is required");
                isValid = false;
            } else if (value.length < 10) {
                setError(subject, "subjectError", "Subject must be at least 10 characters");
                isValid = false;
            } else if (value.length > 50) {
                setError(subject, "subjectError", "Subject cannot exceed 50 characters");
                isValid = false;
            }
        }

        // 🔹 STATUS
        if (status && status.value === "") {
            setError(status, "statusError", "Please select status");
            isValid = false;
        }

        // 🔹 DESCRIPTION
        if (description) {
            let desc = description.value.trim();

            if (desc === "") {
                setError(description, "descriptionError", "Description is required");
                isValid = false;
            } else if (desc.length < 10) {
                setError(description, "descriptionError", "Description must be at least 10 characters");
                isValid = false;
            } else if (desc.length > 300) {
                setError(description, "descriptionError", "Description cannot exceed 300 characters");
                isValid = false;
            }
        }

        // ❌ Stop submit
        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();
            return false;
        }

    });

    // 🔹 Error function (same style)
    function setError(element, errorId, message) {
        element.classList.add("is-invalid");
        const errorElement = document.getElementById(errorId);
        if (errorElement) {
            errorElement.innerText = message;
        }
    }

});