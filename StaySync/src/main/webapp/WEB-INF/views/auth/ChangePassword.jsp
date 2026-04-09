<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
 		<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | ChangePassword</title>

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
		<div class="card shadow-lg border-0 rounded-4 w-100"
			style="max-width: 500px;">
			<div class="card-body p-4 p-md-5">

				<h5 class="fw-bold text-center mb-1">Change Password</h5>
				<p class="text-muted small text-center mb-4">Ensure your account
					stays secure by using a strong password.</p>

				<div class="row">
					<form action="${pageContext.request.contextPath}/ResetPassword"
						method="post" id="changePasswordForm">
						
						<input type="hidden" name="email" value="${email}">
						<!-- New Password -->
						<div class="mb-3">
							<label class="form-label small fw-semibold">New Password</label>
							<div class="input-group">
								<input type="password" class="form-control" name="password" id="password"
									placeholder="Minimum 8 characters"> <span
									class="input-group-text bg-white"> </span>
									<div class="invalid-feedback" id="passwordError"></div>
							</div>
						</div>

						<!-- Confirm Password -->
						<div class="mb-3">
							<label class="form-label small fw-semibold">Confirm New
								Password</label>
							<div class="input-group">
								<input type="password" class="form-control" id="confirmPassword"
									placeholder="Repeat new password"> <span
									class="input-group-text bg-white"> </span>
									<div class="invalid-feedback" id="confirmPasswordError"></div>
							</div>
						</div>


						<div class="d-flex gap-3">
							<a href="${pageContext.request.contextPath}/"><button
									class="btn btn-outline-secondary px-4">Cancel</button></a>
							<button class="btn btn-primary px-4 fw-semibold shadow">Update
								Password</button>
						</div>
					</form>

				</div>

			</div>

		</div>

	</div>
		<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/LoginFormValidation.js"></script>
	
</body>
</html>