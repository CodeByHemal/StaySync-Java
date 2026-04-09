<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Forgot Password</title>
<!-- Bootstrap 5 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>
<body>
	<div
		class="container min-vh-100 d-flex flex-column justify-content-center align-items-center">

		<!-- Card -->
		<div class="card shadow-lg border-0 rounded-4"
			style="max-width: 420px; width: 100%;">



			<!-- Card Body -->
			<div class="card-body px-4 py-5">

				<h4 class="fw-bold text-center">Forgot Password</h4>
				<p class="text-muted text-center small mb-4">Enter the email
					address associated with your account and we'll send you a link to
					reset your password.</p>

				<!-- Form -->
				<form action="${pageContext.request.contextPath}/SendOtp"
					id="forgotForm" method="post">

					<div class="mb-4">
						<label class="form-label small fw-medium">Email Address</label>

						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-envelope text-muted"></i>
							</span> <input type="email" name="email" id="email" class="form-control"
								placeholder="staysync@gmail.com">
							<div class="invalid-feedback" id="emailError"></div>
						</div>
					</div>

					<button type="submit"
						class="btn btn-primary w-100 py-2 fw-semibold">Send OTP</button>

				</form>

				<!-- Back to login -->
				<div class="text-center mt-4">
					<a href="${pageContext.request.contextPath}/"
						class="text-primary text-decoration-none fw-medium"> Back to
						Login </a>
				</div>

			</div>
		</div>

		<!-- Footer -->
		<p class="text-muted small mt-4 text-center">
			Having trouble? <a
				href="${pageContext.request.contextPath}/ContactUs"
				class="text-decoration-underline">Contact Us</a>
		</p>

	</div>
	<c:if test="${not empty message}">

		<div class="position-fixed top-0 end-0 p-3" style="z-index: 9999">

			<div id="liveToast"
				class="toast align-items-center text-white border-0 
             ${type == 'success' ? 'bg-success' : 'bg-danger'}"
				role="alert">

				<div class="d-flex">
					<div class="toast-body">${message}</div>
					<button type="button" class="btn-close btn-close-white me-2 m-auto"
						data-bs-dismiss="toast"></button>
				</div>

			</div>

		</div>

		<script>
			document.addEventListener("DOMContentLoaded", function() {
				var toast = new bootstrap.Toast(document
						.getElementById('liveToast'), {
					delay : 3000
				});
				toast.show();
			});
		</script>

	</c:if>
	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/LoginFormValidation.js"></script>
</body>
</html>

