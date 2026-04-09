<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Title & Stats -->
	<div
		class="d-flex justify-content-between align-items-start mb-4 flex-wrap gap-3">

		<div>
			<h3 class="fw-bold mb-1">Facilities Management</h3>
			<p class="text-muted mb-0">Manage and monitor apartment complex
				amenities.</p>
		</div>

		<div class="card shadow-sm border-0 px-4 py-3">
			<div class="d-flex gap-5">
				<div class="d-flex align-items-end gap-2">
					<a href="${pageContext.request.contextPath}/AddFacility"><button
							class="btn btn-primary shadow-sm">
							<i class="bi bi-plus-lg"></i> Add Facility
						</button></a>
				</div>
				<div>
					<small class="text-muted text-uppercase">Total Facilities</small>
					<h5 class="fw-bold text-primary mb-0">${totalFacilitie}</h5>
				</div>
				<div>
					<small class="text-muted text-uppercase">Active Bookings</small>
					<h5 class="fw-bold text-success mb-0"> ${totalBookedFacilitie} </h5>
				</div>
			</div>
		</div>

	</div>


	<div class="row g-4">

		<!-- LEFT SIDE (Facilities Cards) -->
		<div class="col-lg-12">

			<div class="row g-4">
				<c:forEach var="f" items="${list}">
					<!-- Fitness Center -->
					<div class="col-md-3">
						<div class="card shadow-sm border-0 h-100">

							<div class="position-relative">
								<img
									src="data:image/jpeg;base64,${f.base64Image}"
									class="card-img-top rounded-top" height="200"
									style="object-fit: cover;">
							</div>

							<div class="card-body">
								<h5 class="fw-semibold">${f.facilityName}</h5>
								<p class="text-muted small">${f.description}</p>



								<div class="d-flex gap-2">
									<a href="UpdateFacility/${f.facilityId}"><button class="btn btn-primary w-100">Edit Facility</button></a>

								</div>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>
		</div>
	</div>
</div>


<%@ include file="components/footer.jsp"%>