<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">

	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-2">
		<div>
			<h3 class="fw-bold">Resident Management</h3>
			<p class="text-muted mb-0">Manage and oversee all building
				residents</p>
		</div>

		<a href="${pageContext.request.contextPath}/AddResident"><button
				class="btn btn-primary shadow-sm">
				<i class="bi bi-plus-lg"></i> Add Resident
			</button></a>
	</div>

	<!-- Stat Cards -->
	<div class="row g-3 mb-4">

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">Total Residents</small>
					<h4 class="fw-bold">${totalResidents}</h4>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">Total Security</small>
					<h4 class="fw-bold">${totalSecurity}</h4>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">Active Account</small>
					<h4 class="fw-bold">${activeUsers}</h4>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">Inactive Account</small>
					<h4 class="fw-bold">${inactiveUsers}</h4>
				</div>
			</div>
		</div>

	</div>

	<!-- Search & Table Card -->
	<div class="card border-0 shadow-sm">
		<div
			class="card-body d-flex justify-content-between align-items-center">

			<form action="${pageContext.request.contextPath}/AdminResident"
				method="get" class="w-50">
				<div class="input-group">
					<span class="input-group-text bg-white"> <i
						class="bi bi-search"></i>
					</span> <input type="text" name="keyword" class="form-control"
						placeholder="Search by name, unit, or email..."
						value="${searchText}">

					<button type="submit" class="btn btn-primary">Search</button>
				</div>
			</form>

		</div>

		<!-- Table -->
		<div class="table-responsive">
			<table class="table mb-0">

				<thead class="table-light">
					<tr>
						<th>FullName</th>
						<th>Email</th>
						<th>Unit</th>
						<th>Role</th>
						<th>Status</th>
						<th class="text-end">Actions</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="r" items="${list}">
						<tr>
							<td class="fw-normal">${r.fullname}</td>
							<td class="fw-normal">${r.email}</td>
							<td>
								<div>${r.wingblock}-${r.flatenumber}</div>
							</td>
							<td>${r.role}<br>
							</td>
							<c:if test="${r.status == 'Active'}">
								<td><span class="badge bg-success-subtle text-success">
										${r.status} </span></td>
							</c:if>

							<c:if test="${r.status == 'Inactive'}">
								<td><span class="badge bg-danger-subtle text-danger">
										${r.status} </span></td>
							</c:if>

							<td class="text-end"><a href="UpdateResident/${r.id}"><i
									class="bi bi-pencil text-muted me-3"></i></a></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>

		<!-- Pagination -->
		<div class="d-flex justify-content-between align-items-center p-3">
			<small class="text-muted"> Showing 1 to 4 of 1,284 entries </small>

			<nav>
				<ul class="pagination mb-0">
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