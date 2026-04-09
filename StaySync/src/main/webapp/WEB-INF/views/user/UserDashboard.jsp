<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="mb-4">
		<h3 class="fw-bold mb-1">Resident Dashboard</h3>
		<p class="text-muted">Welcome home, Alex. Here's a quick look at
			your unit status.</p>
	</div>

	<div class="row">

		<!-- LEFT SECTION -->
		<div class="col-lg-12">

			<!-- Top Cards Row -->
			<div class="row g-3 mb-4">

				<!-- Current Bill -->
				<div class="col-md-6">
					<div class="card border-0 text-white shadow-sm"
						style="background: linear-gradient(135deg, #1d4ed8, #2563eb);">
						<div class="card-body">
							<div class="d-flex justify-content-between">
								<span>My Current Bill</span> <span
									class="badge bg-light text-dark">Due in 5 days</span>
							</div>

							<h2 class="fw-bold my-3">₹345.20</h2>

							<button class="btn btn-light btn-sm fw-semibold">
								<i class="bi bi-credit-card"></i> Pay Now
							</button>
						</div>
					</div>
				</div>

				<!-- Open Complaint -->
				<div class="col-md-6">
					<div class="card border-0 shadow-sm">
						<div class="card-body">
							<span class="badge bg-secondary-subtle text-secondary float-end">
								${activeComplaints} Active </span> <small class="text-muted">Open Complaints</small>
							<h5 class="fw-bold mt-2">${latestComplaint.subject}</h5>
							<p class="text-muted small">Status: ${latestComplaint.status}</p>

						
						</div>
					</div>
				</div>

				<!-- Pending Visitors -->
				<div class="col-md-6">
					<div class="card border-0 shadow-sm">
						<div class="card-body">
							<small class="text-muted">Pending Visitors</small>
							<h3 class="fw-bold">${pendingVisitors}</h3>
						</div>
					</div>
				</div>

				<!-- Upcoming Bookings -->
				<div class="col-md-6">
					<div class="card border-0 shadow-sm">
						<div class="card-body">
							<small class="text-muted">Facilitie Bookings</small>
							<h3 class="fw-bold">${totalBookings}</h3>
						</div>
					</div>
				</div>

			</div>

			<!-- Recent Notices -->
			<div class="card border-0 shadow-sm">
				<div class="card-body">

					<div class="d-flex justify-content-between mb-3">
						<div>
							<h5 class="fw-normal mb-0">Recent Notices</h5>
							<small class="text-muted">Latest updates from management</small>
						</div>

					</div>
					<c:forEach var="n" items="${list}">
						<!-- Notice Item -->
						<div class="d-flex gap-3 py-3 border-bottom">
							<div class="bg-purple bg-opacity-10 rounded-circle p-3">
								<i class="bi bi-megaphone text-secondary"></i>
							</div>
							<div>
								<h6 class="fw-semibold">${n.subject}</h6>
								<p class="small text-muted mb-1">${n.message}</p>

							</div>
						</div>
					</c:forEach>
				</div>
			</div>

		</div>
	</div>
</div>
<%@ include file="components/footer.jsp"%>