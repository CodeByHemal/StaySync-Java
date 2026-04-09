<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h4 class="fw-bold mb-1">Visitor Records History</h4>
		</div>
	</div>
	<!-- Stats Cards -->
	<div class="row mt-4 g-4">

		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<p class="text-muted mb-1">TOTAL VISITORS TODAY</p>
					<h3 class="fw-bold">${totalVisitors}</h3>
				</div>
			</div>
		</div>

		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<p class="text-muted mb-1">AVG. STAY DURATION</p>
					<h3 class="fw-bold">1h 45m</h3>
				</div>
			</div>
		</div>

		<div class="col-md-4">
			<div class="card shadow-sm border-0">
				<div class="card-body">
					<p class="text-muted mb-1">PEAK HOURS</p>
					<h3 class="fw-bold">10:00 - 14:00</h3>
				</div>
			</div>
		</div>

	</div>

	<!-- Filters Section -->
	<div class="card shadow-sm border-0 mt-4 mb-4">
		<div class="card-body d-flex flex-wrap gap-3 align-items-center col-2">

			<div class="flex-grow-1">
				<input type="text" class="form-control"
					placeholder="Search visitor or unit...">
			</div>
		</div>
	</div>

	<!-- Visitor Table -->
	<div class="card shadow-sm border-0">
		<div class="table-responsive">
			<table class="table align-middle mb-0">

				<thead class="table-light text-muted small">
					<tr>
						<th>Visitor</th>
						<th>Resident / Unit</th>
						<th>Entry Time</th>
						<th>Exit Time</th>
						<th>Purpose</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="v" items="${list}">
						<!-- Row 1 -->
						<tr>
							<td>
								<div class="d-flex align-items-center gap-3">

									<div>
										<div class="fw-semibold">${v.visitorName}</div>
									</div>
								</div>
							</td>

							<td>
								<div class="fw-semibold">${v.residentEmail}</div>
							</td>

							<td><c:choose>
									<c:when test="${not empty v.checkIn}">
            ${v.checkIn.substring(0, 10)} <br>
										<small class="text-muted"> ${v.checkIn.substring(11, 19)}
										</small>
									</c:when>
									<c:otherwise>
										<span class="text-warning">Not Checked In</span>
									</c:otherwise>
								</c:choose></td>


							<td><c:choose>
									<c:when test="${not empty v.checkOut}">
            ${v.checkIn.substring(0, 10)} <br>
										<small class="text-muted"> ${v.checkOut.substring(11, 19)}
										</small>
									</c:when>
									<c:otherwise>
										<span class="text-warning">Not Checked Out</span>
									</c:otherwise>
								</c:choose></td>

							<td><span class="badge bg-secondary-subtle text-dark">
									${v.purpose} </span></td>

						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>

		<!-- Pagination -->
		<div
			class="card-footer bg-white d-flex justify-content-between align-items-center">
			<small class="text-muted"> Showing 1 to 10 of 245 records </small>

			<nav>
				<ul class="pagination pagination-sm mb-0">
					<li class="page-item disabled"><a class="page-link" href="#">‹</a></li>
					<li class="page-item active"><a class="page-link" href="#">1</a></li>
					<li class="page-item"><a class="page-link" href="#">2</a></li>
					<li class="page-item"><a class="page-link" href="#">3</a></li>
					<li class="page-item disabled"><a class="page-link" href="#">...</a></li>
					<li class="page-item"><a class="page-link" href="#">25</a></li>
					<li class="page-item"><a class="page-link" href="#">›</a></li>
				</ul>
			</nav>
		</div>
	</div>


</div>

<%@ include file="components/footer.jsp"%>