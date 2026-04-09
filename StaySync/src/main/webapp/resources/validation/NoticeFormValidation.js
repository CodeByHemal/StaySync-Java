document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("noticeForm");

    form.addEventListener("submit", function (event) {

        let isValid = true;

        const subject = document.getElementById("subject");
        const message = document.getElementById("message");
        const date = document.getElementById("noticeDate");
        const time = document.getElementById("noticeTime");
        const audience = document.querySelectorAll("input[name='audience']");

   
        document.querySelectorAll(".form-control").forEach(el => {
            el.classList.remove("is-invalid");
        });

        document.querySelectorAll(".invalid-feedback").forEach(el => {
            el.innerText = "";
        });

   
        if (subject) {
            let value = subject.value.trim();

            if (value === "") {
                setError(subject, "subjectError", "Subject is required");
                isValid = false;
            } else if (value.length < 5) {
                setError(subject, "subjectError", "Subject must be at least 5 characters");
                isValid = false;
            } else if (value.length > 100) {
                setError(subject, "subjectError", "Subject cannot exceed 100 characters");
                isValid = false;
            }
        }

        // 🔹 AUDIENCE (radio)
        let selected = false;
        audience.forEach(r => {
            if (r.checked) selected = true;
        });

        if (!selected) {
            document.getElementById("audienceError").innerText = "Please select audience";
            isValid = false;
        }

        
        if (message) {
            let value = message.value.trim();

            if (value === "") {
                setError(message, "messageError", "Message is required");
                isValid = false;
            } else if (value.length < 10) {
                setError(message, "messageError", "Message must be at least 10 characters");
                isValid = false;
            } else if (value.length > 500) {
                setError(message, "messageError", "Message cannot exceed 500 characters");
                isValid = false;
            }
        }

      
        if (date) {
            if (date.value === "") {
                setError(date, "dateError", "Date is required");
                isValid = false;
            }
        }

        if (time) {
            if (time.value === "") {
                setError(time, "timeError", "Time is required");
                isValid = false;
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