<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Add Facility</title>

<!-- Bootstrap CSS -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

</head>

<body class="bg-light">

	<div class="container mt-5">
		<div class="row justify-content-center">

			<div class="col-lg-6 col-md-8">

				<div class="card shadow-sm border-0">

					<div class="card-header bg-white">
						<h5 class="fw-semibold mb-0">
							<i class="bi bi-plus-circle text-primary"></i> Add New Facility
						</h5>
					</div>

					<div class="card-body">

						<form id="facilityForm" action="${pageContext.request.contextPath}/SaveFacility"
							method="post" enctype="multipart/form-data">
							<c:if test="${mode == 'update'}">
								<input type="hidden" name="facilityId" id="faci_id" value="${faci.facilityId}">
							</c:if>
							<!-- Facility Name -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Facility Name</label> <input
									type="text"  id="facilityName" name="facilityName" class="form-control" value="${mode == 'update' ? faci.facilityName : ''}"
									placeholder="e.g. Cinema Room">
									<div class="invalid-feedback" id="nameError"></div>
							</div>

							<!-- Description -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Description</label>
								<textarea name="description" id="description" class="form-control" rows="3"
									placeholder="Brief description of facility">${mode == 'update' ? faci.description : ''}</textarea>
							</div>
							<div class="invalid-feedback" id="descError"></div>
							

							<!-- Booking Type -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Booking Type</label> <select
									id="bookingType"  name="bookingType" class="form-select">
									<option value="Free" ${mode == 'update' && faci.bookingType == 'Free' ? 'selected' : ''}>Free</option>
									<option value="Paid" ${mode == 'update' && faci.bookingType == 'Paid' ? 'selected' : ''}>Paid</option>
									<option value="Approval" ${mode == 'update' && faci.bookingType == 'Approval' ? 'selected' : ''}>By Approval</option>
								</select>
								<div class="invalid-feedback" id="bookingError"></div>
							</div>

							<!-- Slot Time -->
							<div class="mb-3">
								<label  class="form-label fw-semibold">Available Slot</label> <select
									id="slotTime" name="slotTime" class="form-select">
									<option value="6:00 AM" ${mode == 'update' && faci.slotTime == '6:00 AM' ? 'selected' : ''}>6:00 AM</option>
									<option value="8:00 AM" ${mode == 'update' && faci.slotTime == '8:00 AM' ? 'selected' : ''}>8:00 AM</option>
									<option value="10:00 AM" ${mode == 'update' && faci.slotTime == '10:00 AM' ? 'selected' : ''}>10:00 AM</option>
									<option value="4:00 PM" ${mode == 'update' && faci.slotTime == '4:00 PM' ? 'selected' : ''}>4:00 PM</option>
									<option value="6:00 PM" ${mode == 'update' && faci.slotTime == '6:00 PM' ? 'selected' : ''}>6:00 PM</option>
								</select>
								<div class="invalid-feedback" id="slotError"></div>
							</div>

							<div class="row">

								<!-- Capacity -->
								<div class="col-md-6 mb-3">
									<label class="form-label fw-semibold">Max Capacity</label> <input
										type="number" name="capacity" id="capacity" class="form-control" value="${mode == 'update' ? faci.capacity : ''}"
										placeholder="e.g. 20">
								</div>
								<div class="invalid-feedback" id="capacityError"></div>

								<!-- Fee -->
								<div class="col-md-6 mb-3">
									<label class="form-label fw-semibold">Facility Fee</label> <input
										type="text" name="fee" id="fee" class="form-control" value="${mode == 'update' ? faci.fee : ''}"
										placeholder="e.g. 200">
										<div class="invalid-feedback" id="feeError"></div>
								</div>

							</div>

							<!-- Image -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Facility Image</label> <input
									type="file" id="imageFile" name="imageFile" class="form-control">
									<div class="invalid-feedback" id="imageError"></div>
							</div>

							<!-- Button -->
							<button type="submit" class="btn btn-primary w-100">Save
								Facility</button>

						</form>

					</div>

				</div>

			</div>

		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/FacilitieFormValidation.js"></script>
</body>
</html>
