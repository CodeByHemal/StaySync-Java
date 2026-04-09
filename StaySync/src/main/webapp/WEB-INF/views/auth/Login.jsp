<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Login</title>
<!-- Bootstrap 5 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">

</head>
<body>
	<div class="container-fluid vh-100">
		<div class="row h-100">

			<div class="col-md-6 d-md-flex text-white"
				style="background: url('${pageContext.request.contextPath}/resources/images/Apartment.png'); background-size: cover; background-position: center;">
				<div class="p-5 d-flex flex-column justify-content-between w-100">

					<div class="text-center mb-4">
						<div
							class="bg-primary text-white rounded-3 d-inline-flex align-items-center justify-content-center shadow"
							style="width: 48px; height: 48px;">
							<i class="bi bi-buildings fs-4"></i>
						</div>
						<h6 class="fw-bold mb-0">StaySync</h6>
					</div>

					<div>
						<h1 class="fw-bold">
							Smart Living,<br>Simplified Management.
						</h1>
						<p class="mt-3">Connect residents, security, and staff through
							a single, seamless platform designed for the modern era.</p>
					</div>

				</div>
			</div>
			<div
				class="col-md-6 d-flex align-items-center justify-content-center bg-white">
				<div style="width: 420px;">

					<h2 class="fw-bold mb-2">Welcome Back</h2>
					<p class="text-muted mb-4">Please select your role and enter
						your credentials to access the management portal.</p>

					<form action="${pageContext.request.contextPath}/login"
						id="LoginForm" method="post" onsubmit="return validateLogin()">

						<!-- Email -->
						<div class="mb-3">
							<label class="form-label">Email Address</label>
							<div class="input-group">
								<span class="input-group-text"> <i class="bi bi-envelope"></i>
								</span> <input type="email" name="email" id="email"
									class="form-control" placeholder="staysync@gmail.com">

								<div class="invalid-feedback" id="emailError"></div>
							</div>
						</div>


						<!-- Password -->
						<div class="mb-3">
							<label class="form-label">Password</label>
							<div class="input-group">
								<span class="input-group-text"> <i class="bi bi-lock"></i>
								</span> <input type="password" name="password" id="password"
									class="form-control" placeholder="123456">

								<div class="invalid-feedback" id="passwordError"></div>
							</div>
						</div>

						<!-- Forgot -->
						<div
							class="d-flex justify-content-between align-items-center mb-4">
							<a href="${pageContext.request.contextPath}/ForgotPassword"
								class="text-decoration-none"> Forgot password? </a>
						</div>

						<!-- Button -->
						<div class="d-grid mb-4">
							<button type="submit" class="btn btn-md btn-primary">
								Sign In</button>
						</div>


					</form>


					<!-- Footer -->
					<div class="text-center text-muted">
						<small> Don’t have access? <a
							href="${pageContext.request.contextPath}/EditProfile"
							class="text-decoration-none fw-semibold"> Contact Us </a>
						</small>

					</div>

				</div>
			</div>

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
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/LoginFormValidation.js"></script>
</body>
</html>