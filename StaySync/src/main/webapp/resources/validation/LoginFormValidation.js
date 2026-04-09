document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("LoginForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const email = document.getElementById("email");
        const password = document.getElementById("password");

        // Reset
        document.querySelectorAll(".form-control").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 Email Validation
        let emailVal = email.value.trim();
        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (emailVal === "") {
            setError(email, "emailError", "Email is required");
            isValid = false;
        } else if (!emailPattern.test(emailVal)) {
            setError(email, "emailError", "Enter valid email address");
            isValid = false;
        }

        // 🔹 Password Validation
        let passVal = password.value.trim();

        if (passVal === "") {
            setError(password, "passwordError", "Password is required");
            isValid = false;
        } else if (passVal.length < 6) {
            setError(password, "passwordError", "Password must be at least 6 characters");
            isValid = false;
        } else if (passVal.length > 20) {
            setError(password, "passwordError", "Password cannot exceed 20 characters");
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


document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("forgotForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const email = document.getElementById("email");

        // Reset
        email.classList.remove("is-invalid");
        document.getElementById("emailError").innerText = "";

        // Email validation
        let emailVal = email.value.trim();
        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (emailVal === "") {
            setError(email, "emailError", "Email is required");
            isValid = false;
        } else if (!emailPattern.test(emailVal)) {
            setError(email, "emailError", "Enter valid email address");
            isValid = false;
        }

        // Stop submit
        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();
        }

    });

    function setError(element, errorId, message) {
        element.classList.add("is-invalid");
        document.getElementById(errorId).innerText = message;
    }

});

document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("changePasswordForm");

    const password = document.getElementById("password");
    const confirmPassword = document.getElementById("confirmPassword");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        // Reset errors
        document.querySelectorAll(".form-control").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

        // 🔹 PASSWORD VALIDATION
        let passValue = password.value.trim();

        if (passValue === "") {
            setError(password, "passwordError", "Password is required");
            isValid = false;
        } 
        else if (passValue.length < 8) {
            setError(password, "passwordError", "Minimum 8 characters required");
            isValid = false;
        } 
        else if (!/[A-Z]/.test(passValue)) {
            setError(password, "passwordError", "At least 1 uppercase letter required");
            isValid = false;
        } 
        else if (!/[0-9]/.test(passValue)) {
            setError(password, "passwordError", "At least 1 number required");
            isValid = false;
        }

        // 🔹 CONFIRM PASSWORD
        let confirmValue = confirmPassword.value.trim();

        if (confirmValue === "") {
            setError(confirmPassword, "confirmPasswordError", "Confirm password is required");
            isValid = false;
        } 
        else if (confirmValue !== passValue) {
            setError(confirmPassword, "confirmPasswordError", "Passwords do not match");
            isValid = false;
        }

        // ❌ Stop submit
        if (!isValid) {
            event.preventDefault();
            return false;
        }

    });

    // 🔹 Error function
    function setError(element, errorId, message) {
        element.classList.add("is-invalid");
        const error = document.getElementById(errorId);
        if (error) {
            error.innerText = message;
        }
    }

});