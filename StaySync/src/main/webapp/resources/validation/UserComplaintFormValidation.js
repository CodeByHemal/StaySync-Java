document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("complaintForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const type = document.getElementById("complaintType");
        const subject = document.getElementById("subject");
        const description = document.getElementById("description");

        // Reset errors
        document.querySelectorAll(".form-control, .form-select").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 Complaint Type
        if (type.value === "") {
            setError(type, "typeError", "Please select complaint type");
            isValid = false;
        }

        // 🔹 Subject
        let sub = subject.value.trim();

        if (sub === "") {
            setError(subject, "subjectError", "Subject is required");
            isValid = false;
        } else if (sub.length < 5) {
            setError(subject, "subjectError", "Subject must be at least 5 characters");
            isValid = false;
        } else if (sub.length > 50) {
            setError(subject, "subjectError", "Subject cannot exceed 50 characters");
            isValid = false;
        }

        // 🔹 Description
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

        // ❌ Stop submit
        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();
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