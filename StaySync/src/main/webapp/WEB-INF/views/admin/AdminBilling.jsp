<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Billing Management</h3>
			<p class="text-muted mb-0">Track and manage apartment service
				fees and utility bills.</p>
		</div>

		<div class="d-flex gap-2">
			<button class="btn btn-outline-primary">
				<i class="bi bi-download"></i> Export PDF
			</button>
		</div>
	</div>

	<!-- Summary Cards -->
	<div class="row g-3 mb-4">

		<div class="col-md-4">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">Total Billed</small>
					<h4 class="fw-bold">₹42,850.00</h4>
					<small class="text-muted">OCTOBER 2023 CYCLE</small>
				</div>
			</div>
		</div>

		<div class="col-md-4">
			<div
				class="card border-0 shadow-sm border-start border-3 border-success">
				<div class="card-body">
					<small class="text-muted">Paid</small>
					<h4 class="fw-bold text-success">₹31,200.00</h4>
					<small class="text-success">✓ 72.8% achieved</small>
				</div>
			</div>
		</div>

		<div class="col-md-4">
			<div
				class="card border-0 shadow-sm border-start border-3 border-danger">
				<div class="card-body">
					<small class="text-muted">Pending</small>
					<h4 class="fw-bold text-danger">₹11,650.00</h4>
					<small class="text-muted">42 Pending Payments</small>
				</div>
			</div>
		</div>
	</div>

	<!-- Search & Filters -->
	<div class="card border-0 shadow-sm mb-4">
		<div class="card-body">

			<div class="row g-3 align-items-center">

				<div class="col-md-5">
					<div class="input-group">
						<span class="input-group-text bg-white"> <i
							class="bi bi-search"></i>
						</span> <input type="text" class="form-control"
							placeholder="Search by name, unit, or invoice...">
					</div>
				</div>

				<div class="col-md-2">
					<select class="form-select">
						<option>All Status</option>
						<option>Paid</option>
						<option>Pending</option>
						<option>Overdue</option>
					</select>
				</div>
			</div>

		</div>
	</div>

	<!-- Billing Table -->
	<div class="card border-0 shadow-sm">

		<div class="table-responsive">
			<table class="table align-middle mb-0">

				<thead class="table-light">
					<tr>
						<th>Resident</th>
						<th>Unit</th>
						<th>Period</th>
						<th>Amount</th>
						<th>Status</th>
						<th class="text-end">Actions</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="p" items="${list}">

						<tr>
							<td>
								<div class="d-flex align-items-center gap-2">

									<div class="fw-semibold">${p.residentName}</div>
								</div>
								</div>
							</td>
							<td>${p.unitNo}</td>
							<td>${p.period }</td>
							<td>₹${p.amount }</td>
							<td><span class="badge bg-success-subtle text-success"> ${p.status} </span></td>
							<td class="text-end"><i class="bi bi-download text-muted"></i>
							</td>
						</tr>


						</c:forEach>
				</tbody>
			</table>
		</div>

		<!-- Pagination -->
		<div
			class="card-footer d-flex justify-content-between align-items-center">
			<small class="text-muted"> Showing 1–10 of 124 residents </small>

			<nav>
				<ul class="pagination pagination-sm mb-0">
					<li class="page-item disabled"><a class="page-link">‹</a></li>
					<li class="page-item active"><a class="page-link">1</a></li>
					<li class="page-item"><a class="page-link">2</a></li>
					<li class="page-item"><a class="page-link">3</a></li>
					<li class="page-item"><a class="page-link">›</a></li>
				</ul>
			</nav>
		</div>

	</div>
</div>

<%@ include file="components/footer.jsp"%>
