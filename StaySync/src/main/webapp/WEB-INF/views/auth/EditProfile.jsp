<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Edit Profile</title>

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

	<div class="container my-4">

		<!-- Profile Header -->
		<div class="card border-0 shadow-sm mb-4">
			<div class="bg-primary rounded-top" style="height: 120px;"></div>

			<div
				class="card-body d-flex justify-content-between align-items-center">
				<div class="d-flex gap-3 align-items-center">
					<img src="https://i.pravatar.cc/100"
						class="rounded-circle border border-3 border-white"
						style="margin-top: -60px; width: 100px; height: 100px;">

					<div>
						<h5 class="fw-bold mb-1">
							Alex Thompson <span
								class="badge bg-primary bg-opacity-10 text-primary ms-2">
								Resident · Unit 402-B </span>
						</h5>
						<p class="small text-muted mb-0">
							<i class="bi bi-geo-alt"></i> North Wing, Skyline Gardens
							Apartments
						</p>
					</div>
				</div>

				<div class="d-flex gap-2">
					<button class="btn btn-primary btn-sm">
						<i class="bi bi-pencil"></i> Edit Profile
					</button>
					<button class="btn btn-outline-secondary btn-sm">Share</button>
				</div>
			</div>
		</div>

		<div class="row g-4">

			<!-- Left Column -->
			<div class="col-md-3">

				<!-- Quick Stats -->
				<div class="card border-0 shadow-sm mb-3">
					<div class="card-body">
						<h6 class="text-muted text-uppercase small">Quick Stats</h6>
						<div class="d-flex justify-content-between small">
							<span>Member Since</span><span>Jan 2022</span>
						</div>
						<div class="d-flex justify-content-between small">
							<span>Requests Filed</span><span>12</span>
						</div>
						<div class="d-flex justify-content-between small">
							<span>Status</span><span class="text-success">Verified</span>
						</div>
					</div>
				</div>

				<!-- Account Health -->
				<div class="card border-0 shadow-sm">
					<div class="card-body">
						<h6 class="text-muted text-uppercase small">Account Health</h6>
						<div class="progress mb-2" style="height: 6px;">
							<div class="progress-bar bg-primary" style="width: 85%"></div>
						</div>
						<p class="small text-muted mb-0">Your profile is 85% complete.
							Add a phone number to reach 100%.</p>
					</div>
				</div>

			</div>

			<!-- Right Column -->
			<div class="col-md-9">

				<!-- Tabs -->
				<ul class="nav nav-tabs mb-3">
					<li class="nav-item"><a class="nav-link active">Personal
							Info</a></li>
					<li class="nav-item"><a class="nav-link">Account Settings</a>
					</li>
					<li class="nav-item"><a class="nav-link">Activity Log</a></li>
				</ul>

				<!-- Contact & Unit -->
				<div class="card border-0 shadow-sm mb-4">
					<div class="card-body">
						<div class="row g-4">

							<div class="col-md-6">
								<h6 class="fw-bold mb-3">
									<i class="bi bi-person"></i> Contact Information
								</h6>
								<p class="small mb-1">
									<strong>Full Name</strong><br>Alex Thompson
								</p>
								<p class="small mb-1">
									<strong>Email</strong><br>alex.t@example.com
								</p>
								<p class="small mb-0">
									<strong>Phone</strong><br>+1 (555) 123-4567
								</p>
							</div>

							<div class="col-md-6">
								<h6 class="fw-bold mb-3">
									<i class="bi bi-house"></i> Unit Details
								</h6>
								<p class="small mb-1">
									<strong>Apartment Unit</strong><br>402-B, Skyline Gardens
								</p>
								<p class="small mb-1">
									<strong>Lease Status</strong><br>Active (Expires Dec 2024)
								</p>
								<p class="small mb-0">
									<strong>Co-Residents</strong><br>Sarah Thompson (Spouse)
								</p>
							</div>

						</div>

						<hr>

						<!-- Emergency Contact -->
						<h6 class="fw-bold mb-2">
							<i class="bi bi-exclamation-circle text-danger"></i> Emergency
							Contact
						</h6>

						<div
							class="bg-light rounded-3 p-3 d-flex justify-content-between small">
							<span><strong>Name:</strong> Robert Thompson</span> <span><strong>Relation:</strong>
								Father</span> <span><strong>Phone:</strong> +1 (555) 987-6543</span>
						</div>
					</div>
				</div>

				<!-- Notifications -->
				<div class="card border-0 shadow-sm">
					<div class="card-body">
						<div class="d-flex justify-content-between mb-3">
							<h6 class="fw-bold">Notification Preferences</h6>
							<a href="#" class="small text-decoration-none">Update
								Settings</a>
						</div>

						<div class="row g-3">
							<div
								class="col-md-6 d-flex justify-content-between align-items-center bg-light rounded-3 p-3">
								<span><i class="bi bi-envelope"></i> Email Notifications</span>
								<div class="form-check form-switch">
									<input class="form-check-input" type="checkbox" checked>
								</div>
							</div>

							<div
								class="col-md-6 d-flex justify-content-between align-items-center bg-light rounded-3 p-3">
								<span><i class="bi bi-chat"></i> SMS Alerts</span>
								<div class="form-check form-switch">
									<input class="form-check-input" type="checkbox">
								</div>
							</div>

							<div
								class="col-md-6 d-flex justify-content-between align-items-center bg-light rounded-3 p-3">
								<span><i class="bi bi-shield"></i> Security Alerts</span>
								<div class="form-check form-switch">
									<input class="form-check-input" type="checkbox" checked>
								</div>
							</div>

							<div
								class="col-md-6 d-flex justify-content-between align-items-center bg-light rounded-3 p-3">
								<span><i class="bi bi-megaphone"></i> Community
									Announcements</span>
								<div class="form-check form-switch">
									<input class="form-check-input" type="checkbox" checked>
								</div>
							</div>
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>

</body>
</html>