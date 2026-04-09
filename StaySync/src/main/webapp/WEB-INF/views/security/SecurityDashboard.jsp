<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Dashboard Title -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold">Security Daily</h3>
		</div>
	</div>


	<!-- Stats Cards -->
	<div class="row mb-4">

		<!-- Expected Today -->
		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<div class="d-flex justify-content-between">
						<i class="bi bi-calendar-check fs-4 text-primary"></i>
					</div>

					<h6 class="mt-3 text-muted">Pending Today</h6>
					<h2 class="fw-bold">
						${pendingVisitors} <small class="fs-6 text-muted">Visitors</small>
					</h2>
				</div>
			</div>
		</div>

		<!-- Currently Inside -->
		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<div class="d-flex justify-content-between">
						<i class="bi bi-people fs-4 text-primary"></i>
					</div>

					<h6 class="mt-3 text-muted">Currently Inside</h6>
					<h2 class="fw-bold">
						${checkInVisitors} <small class="fs-6 text-muted">Visitors</small>
					</h2>

				</div>
			</div>
		</div>

		<!-- Checked Out -->
		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<div class="d-flex justify-content-between">
						<i class="bi bi-box-arrow-right fs-4 text-success"></i>
					</div>

					<h6 class="mt-3 text-muted">Checked-Out</h6>
					<h2 class="fw-bold">
						${checkOutVisitors} <small class="fs-6 text-muted">Total</small>
					</h2>

				</div>
			</div>
		</div>

	</div>


	<!-- Live Visitor Feed -->
	<div class="card shadow-sm border-0">

		<div class="card-header bg-white">
			<h5 class="mb-0 fw-bold">Live Visitor Feed</h5>
		</div>

		<div class="table-responsive">
			<table class="table align-middle mb-0">

				<thead class="table-light">
					<tr>
						<th>Visitor Details</th>
						<th>Resident Unit</th>
						<th>Entry Time</th>
						<th>Status</th>
						<th class="text-end">Actions</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="v" items="${visitors}">
						<tr>
							<td><strong>${v.visitorName}</strong><br> <small
								class="text-muted">${v.purpose}</small></td>

							<td>${v.wingBlock} - ${v.unitNo}</td>

							<td>${v.visitDatetime}</td>

							<td><span class="badge bg-success">${v.status}</span></td>

							<td class="text-end"><a href="${pageContext.request.contextPath}/checkout?id=${v.requestId}"
								class="text-primary"> Check Out </a></td>
						</tr>
					</c:forEach>
				</tbody>

			</table>
		</div>

	</div>

</div>

<%@ include file="components/footer.jsp"%>