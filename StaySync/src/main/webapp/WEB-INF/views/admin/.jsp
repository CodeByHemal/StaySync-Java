<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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

				<form action="/saveComplaint" method="post">

					<div class="row g-3">

						<!-- Resident Name -->
						<div class="col-md-6">
							<label class="form-label">Resident Name</label> <input
								type="text" name="residentName" class="form-control"
								placeholder="Enter your name" required>
						</div>

						<!-- Flat Number -->
						<div class="col-md-6">
							<label class="form-label">Flat / Room No</label> <input
								type="text" name="roomNo" class="form-control"
								placeholder="Enter flat number" required>
						</div>

						<!-- Complaint Type -->
						<div class="col-md-6">
							<label class="form-label">Complaint Type</label> <select
								name="type" class="form-select" required>
								<option value="">Select Type</option>
								<option>Maintenance</option>
								<option>Security</option>
								<option>Water Supply</option>
								<option>Electricity</option>
								<option>Cleaning</option>
								<option>Other</option>
							</select>
						</div>

						<div class="col-md-6">
							<label class="form-label">Subject</label> <input type="text"
								name="subject" class="form-control" placeholder="Enter Subject"
								required>
						</div>

						<!-- Complaint Date -->
						<div class="col-md-6">
							<label class="form-label">Complaint Date</label> <input
								type="date" name="complaintDate" class="form-control" required>
						</div>

						<!-- Attachment -->
						<div class="col-md-6">
							<label class="form-label">Upload Image (Optional)</label> <input
								type="file" name="attachment" class="form-control">
						</div>

						<!-- Description -->
						<div class="col-12">
							<label class="form-label">Complaint Description</label>
							<textarea name="description" class="form-control" rows="4"
								placeholder="Describe your issue in detail..." required></textarea>
						</div>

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
</body>
</html>