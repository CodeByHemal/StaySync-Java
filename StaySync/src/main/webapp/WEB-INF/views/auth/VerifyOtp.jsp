<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Verify OTP</title>
<!-- Bootstrap -->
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
		class="container min-vh-100 d-flex align-items-center justify-content-center">
		<div class="card border-0 shadow-lg rounded-4 p-4 text-center"
			style="max-width: 420px; width: 100%;">

			<!-- Icon -->
			<div class="mb-3">
				<div
					class="bg-primary bg-opacity-10 rounded-circle d-inline-flex align-items-center justify-content-center"
					style="width: 72px; height: 72px;">
					<i class="bi bi-shield-check text-primary fs-2"></i>
				</div>
			</div>

			<!-- Title -->
			<h4 class="fw-bold">Verify Your Identity</h4>
			<p class="text-muted small mb-4">
				We've sent a 6-digit security code to your email<br> 
				<strong>***************037@gmail.com</strong>
			</p>
			<form action="${pageContext.request.contextPath}/CheckOtp"
				method="post">
				<!-- OTP Inputs -->
				<input type="text" name="otp" placeholder="123456"
					class="form-control mb-3">
				<input type="hidden" name="email" value="${email}">
				<!-- Button -->
				<button type="submit" class="btn btn-primary w-100 py-2 fw-semibold mb-3">
					Verify Code</button>

			</form>
			
			<hr>
			<!-- Back -->
			<a href="${pageContext.request.contextPath}/"
				class="text-decoration-none text-primary fw-medium"> ← Back to
				Login </a>
		</div>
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

</body>
</html>