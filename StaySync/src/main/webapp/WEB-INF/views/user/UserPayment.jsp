<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">

	<!-- Page Header -->
	<div
		class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
		<div>
			<h3 class="fw-bold mb-1">My Bills and Payments</h3>
			<p class="text-muted mb-0">Manage your billing history and
				outstanding balances.</p>
		</div>

		<div class="d-flex align-items-center gap-2">
			<button class="btn btn-primary">
				<i class="bi bi-credit-card"></i> Pay Now
			</button>
			<button class="btn btn-light">
				<i class="bi bi-bell"></i>
			</button>
		</div>
	</div>


	<!-- Outstanding Section -->
	<div class="card shadow-sm border-0 mb-4">
		<div class="card-body">

			<div class="row align-items-center g-4">

				<!-- Current Outstanding -->
				<div class="col-lg-6 d-flex align-items-center gap-3">
					<div class="bg-primary bg-opacity-10 p-3 rounded">
						<i class="bi bi-bank fs-3 text-primary"></i>
					</div>
					<div>
						<small class="text-muted">Total Amount Paid</small>
						<h2 class="fw-bold mb-0">₹1,240.50</h2>
					</div>
				</div>

				<!-- Last Payment -->
				<div class="col-md-3">
					<div class="border rounded p-3">
						<small class="text-muted">Last Payment</small>
						<h6 class="fw-semibold mb-1">₹1,100.00</h6>
						<small class="text-muted">Oct 12, 2023</small>
					</div>
				</div>

			</div>

		</div>
	</div>


	<!-- Past Invoices -->
	<div class="card shadow-sm border-0 mb-4">
		<div class="card-body">

			<div class="d-flex justify-content-between align-items-center mb-3">
				<h5 class="fw-semibold mb-0">Past Invoices</h5>
				<div>
					<button class="btn btn-outline-secondary btn-sm">Filter</button>
					<button class="btn btn-outline-secondary btn-sm">Export
						All</button>
				</div>
			</div>

			<div class="table-responsive">
				<table class="table align-middle">
					<thead class="table-light text-muted small">
						<tr>
							<th>Month</th>
							<th>Type</th>
							<th>Amount</th>
							<th>Status</th>
							<th class="text-end">Action</th>
						</tr>
					</thead>

					<tbody>

						<tr>
							<td><strong>September 2023</strong><br> <small
								class="text-muted">Due Sep 30</small></td>
							<td>Maintenance</td>
							<td>$1,100.00</td>
							<td><span class="badge bg-success">Paid</span></td>
							<td class="text-end"><i class="bi bi-download"></i></td>
						</tr>

						<tr>
							<td><strong>August 2023</strong><br> <small
								class="text-muted">Due Aug 31</small></td>
							<td>Maintenance</td>
							<td>$1,150.25</td>
							<td><span class="badge bg-success">Paid</span></td>
							<td class="text-end"><i class="bi bi-download"></i></td>
						</tr>

						<tr>
							<td><strong>June 2023</strong><br> <small>Due
									Jun 31</small></td>
							<td>Late Payment Fine</td>
							<td>₹15.00</td>
							<td><span class="badge bg-danger">Unpaid</span></td>
							<td class="text-end"><i class="bi bi-download"></i></td>
						</tr>

						<tr>
							<td><strong>May 2023</strong><br> <small
								class="text-muted">Due May 31</small></td>
							<td>Utilities</td>
							<td>$1,080.50</td>
							<td><span class="badge bg-success">Paid</span></td>
							<td class="text-end"><i class="bi bi-download"></i></td>
						</tr>

					</tbody>
				</table>
			</div>

			<!-- Pagination -->
			<div class="d-flex justify-content-between align-items-center mt-3">
				<small class="text-muted">Showing 1 to 5 of 24 invoices</small>

				<nav>
					<ul class="pagination pagination-sm mb-0">
						<li class="page-item disabled"><a class="page-link" href="#">‹</a></li>
						<li class="page-item active"><a class="page-link" href="#">1</a></li>
						<li class="page-item"><a class="page-link" href="#">2</a></li>
						<li class="page-item"><a class="page-link" href="#">3</a></li>
						<li class="page-item"><a class="page-link" href="#">›</a></li>
					</ul>
				</nav>
			</div>

		</div>
	</div>
</div>
<%@ include file="components/footer.jsp"%>