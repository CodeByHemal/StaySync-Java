<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Book Apartment Facilities</h3>
			<p class="text-muted">Reserve your spot for the community
				amenities.</p>
		</div>
	</div>

	<div class="row g-3">

		<!-- LEFT SECTION -->
		<div class="col-lg-12">

			<div class="row g-4 mb-4">

				<c:forEach var="f" items="${facilities}">

					<div class="col-md-3">
						<div class="card shadow-sm">

							<img src="data:image/jpeg;base64,${f.base64Image}"
								class="card-img-top" height="150" style="object-fit: cover;">

							<div class="card-body">

								<div class="d-flex justify-content-between align-items-center">
									<h6 class="fw-bold mb-0">${f.facilityName}</h6>

									<!-- FREE / PAID -->
									<span
										class="badge 
                        ${f.fee == 0 ? 'bg-success-subtle text-success' : 'bg-warning-subtle text-warning'}">

										${f.fee == 0 ? 'FREE' : 'PAID'} </span>
								</div>

								<p class="small text-muted mt-2">${f.description}</p>

								<small class="text-muted"> ${f.capacity} Spots </small>

								<!-- BOOKED TAG -->
								<c:if test="${bookedList.contains(f.facilityId)}">
									<div class="mt-2">
										<span class="badge bg-primary">BOOKED</span>
									</div>
								</c:if>

								<!-- BOOK BUTTON -->
								<form action="${pageContext.request.contextPath}/BookFacility"
									method="post" class="mt-3">

									<input type="hidden" name="facilityId" value="${f.facilityId}">
									<input type="hidden" name="date" value="2026-03-21"> <input
										type="hidden" name="slot" value="08:00 AM">

									<button class="btn btn-sm btn-primary w-100"
										<c:if test="${bookedList.contains(f.facilityId)}">disabled</c:if>>
										Confirm Booking</button>

								</form>

							</div>
						</div>
					</div>
				</c:forEach>
			</div>
		</div>
	</div>
</div>

<%@ include file="components/footer.jsp"%>