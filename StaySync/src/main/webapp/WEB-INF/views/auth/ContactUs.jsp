<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Contact Us</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>
<body>
	<div class="container py-5">

		<!-- Page Header -->
		<div class="text-center mb-5">
			<h2 class="fw-bold">Contact Us</h2>
			<p class="text-muted">We'd love to hear from you. Please fill out
				the form below or use our contact details.</p>
		</div>

		<div class="row g-4">

			<!-- Contact Form -->
			<div class="col-lg-7">
				<div class="card shadow-sm border-0">
					<div class="card-body p-4">

						<form>

							<div class="row">
								<div class="col-md-6 mb-3">
									<label class="form-label">Full Name</label> <input type="text"
										class="form-control" placeholder="Enter your full name">
								</div>

								<div class="col-md-6 mb-3">
									<label class="form-label">Email Address</label> <input
										type="email" class="form-control"
										placeholder="Enter your email">
								</div>
							</div>

							<div class="mb-3">
								<label class="form-label">Subject</label> <input type="text"
									class="form-control" placeholder="Enter subject">
							</div>

							<div class="mb-3">
								<label class="form-label">Message</label>
								<textarea class="form-control" rows="5"
									placeholder="Write your message here..."></textarea>
							</div>

							<button type="submit" class="btn btn-primary w-100">
								<i class="bi bi-send"></i> Send Message
							</button>

						</form>

					</div>
				</div>
			</div>


			<!-- Contact Information -->
			<div class="col-lg-5">
				<div class="card shadow-sm border-0 mb-4">
					<div class="card-body p-4">

						<h5 class="fw-bold mb-4">Get in Touch</h5>

						<div class="mb-3">
							<i class="bi bi-geo-alt text-primary me-2"></i> <strong>Address</strong>
							<p class="text-muted mb-0">
								123 Skyline Avenue,<br> Downtown District,<br> New
								York, NY 10001
							</p>
						</div>

						<div class="mb-3">
							<i class="bi bi-telephone text-primary me-2"></i> <strong>Phone</strong>
							<p class="text-muted mb-0">+91 6352359094</p>
						</div>

						<div class="mb-3">
							<i class="bi bi-envelope text-primary me-2"></i> <strong>Email</strong>
							<p class="text-muted mb-0">staysync@gmail.com</p>
						</div>

						<div>
							<i class="bi bi-clock text-primary me-2"></i> <strong>Working
								Hours</strong>
							<p class="text-muted mb-0">
								Monday - Friday: 9:00 AM - 6:00 PM<br> Saturday: 10:00 AM -
								4:00 PM
							</p>
						</div>

					</div>
				</div>

			</div>

		</div>

	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>