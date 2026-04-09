<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<meta charset="UTF-8">
<title>StaySync | Complaint Form</title>
</head>
<body>
	<div class="container mt-4">

		<!-- Page Title -->
		<div class="d-flex justify-content-between align-items-center mb-4">
			<h4 class="fw-bold">Register Complaint</h4>
			<a href="${pageContext.request.contextPath}/AdminComplaint"
				class="btn btn-secondary btn-sm"> View Complaints </a>
		</div>

		<!-- Complaint Card -->
		<div class="card shadow-sm">
			<div class="card-body">

				<form id="complaintForm"
					action="${pageContext.request.contextPath}/SaveComplaint"
					method="post">

					<div class="row g-3">
						<c:if test="${mode == 'update'}">
							<input type="hidden" name="complaintId" id="com_id"
								value="${com.complaintId}">
						</c:if>
						<!-- Resident Name -->
						<div class="col-md-6">
							<label class="form-label">Resident Email</label> <input
								type="text" name="residentEmail" class="form-control"
								placeholder="Enter your email" id="residentEmail"
								${mode == 'update' ? 'disabled' : ''}
								value="${mode == 'update' ? com.residentEmail : ''}">
							<div class="invalid-feedback" id="emailError"></div>
						</div>

						<!-- Complaint Type -->
						<div class="col-md-6">
							<label class="form-label">Complaint Type</label> <select
								name="complaintType" id="complaintType" class="form-select">
								<option value="">Select Type</option>
								<option value="Maintenance"
									${mode == 'update' && com.complaintType == 'Maintenance' ? 'selected' : ''}>Maintenance</option>
								<option value="Security"
									${mode == 'update' && com.complaintType == 'Security' ? 'selected' : ''}>Security</option>
								<option value="Water Supply"
									${mode == 'update' && com.complaintType == 'Water Supply' ? 'selected' : ''}>Water
									Supply</option>
								<option value="Electricity"
									${mode == 'update' && com.complaintType == 'Electricity' ? 'selected' : ''}>Electricity</option>
								<option value="Cleaning"
									${mode == 'update' && com.complaintType == 'Cleaning' ? 'selected' : ''}>Cleaning</option>
								<option value="Other"
									${mode == 'update' && com.complaintType == 'Other' ? 'selected' : ''}>Other</option>
							</select>
							<div class="invalid-feedback" id="typeError"></div>
						</div>

						<div class="col-md-6">
							<label class="form-label">Subject</label> <input type="text"
								name="subject" class="form-control" placeholder="Enter Subject"
								id="subject"
								value="${mode == 'update' ? com.subject : ''}">
							<div class="invalid-feedback" id="subjectError"></div>
						</div>

						<!-- Complaint Type -->
						<div class="col-md-6">
							<label class="form-label">Complaint Stauts</label> <select
								name="status" class="form-select" id="status">
								<option value="">Select Type</option>
								<option value="Pending"
									${mode == 'update' && com.status == 'Pending' ? 'selected' : ''}>Pending</option>
								<option value="In Progress"
									${mode == 'update' && com.status == 'In Progress' ? 'selected' : ''}>In
									Progress</option>
								<option value="Resolved"
									${mode == 'update' && com.status == 'Resolved' ? 'selected' : ''}>Resolved</option>
							</select>
							<div class="invalid-feedback" id="statusError"></div>
						</div>

						<!-- Description -->
						<div class="col-12">
							<label class="form-label">Complaint Description</label>
							<textarea name="description" class="form-control" rows="4" id="description"
								placeholder="Describe your issue in detail...">${mode == 'update' ? com.description : ''}</textarea>
						</div>
						<div class="invalid-feedback" id="descriptionError"></div>
					</div>

					<!-- Buttons -->
					<div class="mt-4 text-end">

						<button type="submit" class="btn btn-primary">Submit
							Complaint</button>
					</div>

				</form>

			</div>
		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/ComplaintFormValidation.js"></script>
</body>
</html>