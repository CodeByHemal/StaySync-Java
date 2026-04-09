document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("visitorForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const name = document.getElementById("visitorName");
        const phone = document.getElementById("visitorPhone");
        const datetime = document.getElementById("visitDatetime");
        const purpose = document.getElementById("purpose");
        const description = document.getElementById("description");

        // Reset
        document.querySelectorAll(".form-control, .form-select").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 Visitor Name
        let nameVal = name.value.trim();
        if (nameVal === "") {
            setError(name, "nameError", "Visitor name is required");
            isValid = false;
        } else if (nameVal.length < 3) {
            setError(name, "nameError", "Name must be at least 3 characters");
            isValid = false;
        }

        // 🔹 Phone
        let phonePattern = /^[0-9]{10}$/;
        let phoneVal = phone.value.trim();

        if (phoneVal === "") {
            setError(phone, "phoneError", "Phone number is required");
            isValid = false;
        } else if (!phonePattern.test(phoneVal)) {
            setError(phone, "phoneError", "Phone must be 10 digits");
            isValid = false;
        }

        // 🔹 DateTime
        let dtVal = datetime.value;

        if (dtVal === "") {
            setError(datetime, "datetimeError", "Visit date & time required");
            isValid = false;
        } else {
            let selectedDate = new Date(dtVal);
            let now = new Date();

            if (selectedDate < now) {
                setError(datetime, "datetimeError", "Cannot select past date/time");
                isValid = false;
            }
        }

        // 🔹 Purpose
        if (!purpose.value) {
            setError(purpose, "purposeError", "Please select purpose");
            isValid = false;
        }

        // 🔹 Description (optional but validated if filled)
        let descVal = description.value.trim();
        if (descVal !== "" && descVal.length < 5) {
            setError(description, "descriptionError", "Minimum 5 characters required");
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