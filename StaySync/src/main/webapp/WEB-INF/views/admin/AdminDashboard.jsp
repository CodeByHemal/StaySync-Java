<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>

<div class="col-md-10 p-4">

	<h3 class="fw-bold">Dashboard Overview</h3>
	<p class="text-muted">Welcome back, here’s what’s happening today.</p>

	<!-- Stat Cards -->
	<div class="row g-3 mb-4">

		<div class="col-md-3">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<h6>Total Residents</h6>
					<h3 class="fw-bold">${totalResidents}</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<h6>Today's Visitors</h6>
					<h3 class="fw-bold">${totalVisitors}</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<h6>Total Pending Bills</h6>
					<h3 class="fw-bold">₹12,450</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<h6>Open Complaints</h6>
					<h3 class="fw-bold text-danger">${totalComplaints}</h3>
				</div>
			</div>
		</div>

	</div>


	<!-- Activity Section -->
	<div class="card shadow-sm border-0">
		<div class="card-body">
			<h5 class="fw-bold">Recent Activity</h5>

			<!-- Notice Item -->
			<div class="d-flex gap-3 py-3 border-bottom">
				<div class="bg-purple bg-opacity-10 rounded-circle p-3">
					<i class="bi bi-megaphone text-secondary"></i>
				</div>
				<div>
					<h6 class="fw-semibold">Scheduled Water Maintenance</h6>
					<p class="small text-muted mb-1">Please be informed that there
						will be a scheduled water supply interruption.</p>

				</div>
			</div>

			<!-- Notice Item -->
			<div class="d-flex gap-3 py-3 border-bottom">
				<div class="bg-purple bg-opacity-10 rounded-circle p-3">
					<i class="bi bi-megaphone text-secondary"></i>
				</div>
				<div>
					<h6 class="fw-semibold">Annual Summer Rooftop Social</h6>
					<p class="small text-muted mb-1">Join your neighbors for drinks
						and appetizers this Saturday.</p>

				</div>
			</div>

			<!-- Notice Item -->
			<div class="d-flex gap-3 py-3">
				<div class="bg-purple bg-opacity-10 rounded-circle p-3">
					<i class="bi bi-megaphone text-secondary"></i>
				</div>
				<div>
					<h6 class="fw-semibold">New Security Protocol for Deliveries</h6>
					<p class="small text-muted mb-1">All delivery drivers must
						register at the main gate.</p>

				</div>
			</div>
		</div>
	</div>

</div>
<%@ include file="components/footer.jsp"%>