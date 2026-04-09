<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Resident Form</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>
<body>
	<div class="container mt-4">

		<!-- Page Title -->
		<div class="d-flex justify-content-between align-items-center mb-4">
			<h4 class="fw-bold">Add New Resident</h4>
			<a href="${pageContext.request.contextPath}/AdminResident"
				class="btn btn-secondary btn-sm"> Back to List </a>
		</div>

		<!-- Card -->
		<div class="card shadow-sm">
			<div class="card-body">

				<form id="residentForm"
					action="${pageContext.request.contextPath}/SaveResident"
					method="post" enctype="multipart/form-data">

					<div class="row g-3">
						<c:if test="${mode == 'update'}">
							<input type="hidden" name="id" id="res_id" value="${res.id}">
						</c:if>
						<!-- Full Name -->
						<div class="col-md-6">
							<label class="form-label">Full Name</label> <input type="text"
								name="fullname" class="form-control"
								value="${mode == 'update' ? res.fullname : ''}"
								placeholder="Enter full name" id="fullname">

							<div class="invalid-feedback" id="fullnameError"></div>
						</div>

						<!-- Email -->
						<div class="col-md-6">
							<label class="form-label">Email</label> <input type="email"
								name="email" id="email" class="form-control"
								value="${mode == 'update' ? res.email : ''}"
								placeholder="Enter email" ${mode == 'update' ? 'disabled' : ''}>
							<div class="invalid-feedback" id="emailError"></div>
						</div>


						<!-- Phone -->
						<div class="col-md-6">
							<label class="form-label">Phone Number</label> <input type="tel"
								name="phonenumber" id="phone" class="form-control"
								value="${mode == 'update' ? res.phonenumber : ''}"
								placeholder="Enter phone number">
							<div class="invalid-feedback" id="phoneError"></div>
						</div>

						<!-- Flat / Room No -->
						<div class="col-md-6">
							<label class="form-label">Room No</label> <input type="text"
								name="flatenumber" id="flat" class="form-control"
								value="${mode == 'update' ? res.flatenumber : ''}"
								placeholder="Enter flat number">
							<div class="invalid-feedback" id="flatError"></div>
						</div>


						<!-- Wing / Block -->
						<div class="col-md-6">
							<label class="form-label">Block</label> <select name="wingblock"
								id="wingblock" class="form-select">
								<option value="">Select Block</option>
								<option value="A"
									${mode == 'update' && res.wingblock == 'A' ? 'selected' : ''}>A</option>
								<option value="B"
									${mode == 'update' && res.wingblock == 'B' ? 'selected' : ''}>B</option>
								<option value="C"
									${mode == 'update' && res.wingblock == 'C' ? 'selected' : ''}>C</option>
							</select>

							<div class="invalid-feedback" id="wingError"></div>
						</div>

						<div class="col-md-6">
							<label class="form-label">Status</label> <select name="status"
								class="form-select" id="status">
								<option value="">Select Status</option>
								<option value="Active"
									${mode == 'update' && res.status == 'Active' ? 'selected' : ''}>Active</option>
								<option value="Inactive"
									${mode == 'update' && res.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
							</select>

							<div class="invalid-feedback" id="statusError"></div>
						</div>



						<!-- Role -->
						<div class="col-md-6">
							<label class="form-label">Role</label> <select name="role"
								class="form-select" id="role">
								<option value="">Select Role</option>
								<option value="Admin"
									${mode == 'update' && res.role == 'Admin' ? 'selected' : ''}>Admin</option>
								<option value="Resident"
									${mode == 'update' && res.role == 'Resident' ? 'selected' : ''}>Resident</option>
								<option value="Security"
									${mode == 'update' && res.wingblock == 'Security' ? 'selected' : ''}>Security</option>
							</select>

							<div class="invalid-feedback" id="roleError"></div>
						</div>


						<!-- Profile Image -->
						<div class="col-md-6">
							<label class="form-label">Profile Image</label> <input
								type="file" name="imageFile" id="profileImage"
								class="form-control">

							<div id="profileImageError" class="invalid-feedback"></div>
						</div>

					</div>

					<!-- Buttons -->
					<div class="mt-4 text-end">
						<button type="submit" class="btn btn-primary">Save
							Resident</button>
					</div>

				</form>

			</div>
		</div>

	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/ResidentFormValidation.js"></script>
</body>
</html>