<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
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
			<h4 class="fw-bold">Visitor Entry Request</h4>
			<a href="${pageContext.request.contextPath}/AdminVisitor"
				class="btn btn-secondary btn-sm"> View Visitors </a>
		</div>

		<!-- Card -->
		<div class="card shadow-sm">
			<div class="card-body">

				<form action="/saveVisitor" method="post">

					<div class="row g-3">

						<!-- Visitor Name -->
						<div class="col-md-6">
							<label class="form-label">Visitor Name</label> <input type="text"
								name="visitorName" class="form-control"
								placeholder="Enter visitor name" required>
						</div>

						<!-- Phone Number -->
						<div class="col-md-6">
							<label class="form-label">Visitor Phone</label> <input type="tel"
								name="visitorPhone" class="form-control"
								placeholder="Enter phone number" required>
						</div>

						<!-- Resident Name -->
						<div class="col-md-6">
							<label class="form-label">Resident Name</label> <input
								type="text" name="residentName" class="form-control"
								placeholder="Enter resident name" required>
						</div>

						<!-- Unit Number -->
						<div class="col-md-6">
							<label class="form-label">Unit / Flat Number</label> <input
								type="text" name="unitNumber" class="form-control"
								placeholder="Enter unit number" required>
						</div>

						<!-- Entry Date -->
						<div class="col-md-6">
							<label class="form-label">Entry Date</label> <input type="date"
								name="entryDate" class="form-control" required>
						</div>

						<!-- Entry Time -->
						<div class="col-md-6">
							<label class="form-label">Entry Time</label> <input type="time"
								name="entryTime" class="form-control" required>
						</div>

						<!-- Exit Time -->
						<div class="col-md-6">
							<label class="form-label">Expected Exit Time</label> <input
								type="time" name="exitTime" class="form-control">
						</div>

						<!-- Purpose -->
						<div class="col-md-6">
							<label class="form-label">Purpose</label> <select name="purpose"
								class="form-select" required>
								<option value="">Select Purpose</option>
								<option>Guest</option>
								<option>Delivery</option>
								<option>Maintenance</option>
								<option>Service</option>
								<option>Other</option>
							</select>
						</div>

						<!-- ID Proof -->
						<div class="col-12">
							<label class="form-label">Upload ID Proof (Optional)</label> <input
								type="file" name="idProof" class="form-control">
						</div>

					</div>

					<!-- Buttons -->
					<div class="mt-4 text-end">
						<button type="reset" class="btn btn-outline-secondary">
							Reset</button>
						<button type="submit" class="btn btn-primary">Submit
							Request</button>
					</div>

				</form>

			</div>
		</div>

	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>