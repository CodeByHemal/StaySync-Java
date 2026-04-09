<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>

<div class="col-md-10 p-4">

	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Visitor Request</h3>
			<p class="text-muted mb-0">Fill in visitor details for secure
				entry approval</p>
		</div>
		<a href="${pageContext.request.contextPath}/VisitorStatus"
			class="btn btn-outline-primary btn-sm"> <i
			class="bi bi-clock-history"></i> View Status
		</a>
	</div>

	<form id="visitorForm" action="${pageContext.request.contextPath}/SaveVisitor"
		method="post">

		<div class="card shadow-sm border-0 mb-4">
			<div class="card-body p-4">

				<h5 class="fw-semibold mb-3">
					<i class="bi bi-person text-primary"></i> Visitor Details
				</h5>

				<div class="row g-4">

					<!-- Visitor Name -->
					<div class="col-md-6">
						<label class="form-label">Visitor Name</label>
						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-person"></i>
							</span> <input type="text" name="visitorName" class="form-control" id="visitorName"
								placeholder="Enter full name" >
						</div>
						<div class="invalid-feedback" id="nameError"></div>
					</div>
					<div class="col-md-6">
						<label class="form-label">Resident Email</label>
						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-person"></i>
							</span> <input type="email" name="residentEmail" class="form-control" 
								placeholder="Enter Email" >
						</div>
					</div>

					<!-- Phone -->
					<div class="col-md-6">
						<label class="form-label">Phone Number</label>
						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-telephone"></i>
							</span> <input type="number" name="visitorPhone" class="form-control" id="visitorPhone"
								placeholder="+91 XXXXX XXXXX" >
						</div>
						<div class="invalid-feedback" id="phoneError"></div>
					</div>

				</div>

			</div>
		</div>

		<!-- Visit Details -->
		<div class="card shadow-sm border-0">
			<div class="card-body p-4">

				<h5 class="fw-semibold mb-3">
					<i class="bi bi-calendar-event text-primary"></i> Visit Details
				</h5>

				<div class="row g-4">

					<!-- Date Time -->
					<div class="col-md-6">
						<label class="form-label">Visit Date - Time</label>
						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-calendar"></i>
							</span> <input type="datetime-local" name="visitDatetime" id="visitDatetime"
								class="form-control" >
						</div>
						<div class="invalid-feedback" id="datetimeError"></div>
					</div>

					<!-- Purpose -->
					<div class="col-md-6">
						<label class="form-label">Purpose</label> <select name="purpose" id="purpose"
							class="form-select">
							<option value="Personal">Personal Visit</option>
							<option value="Delivery">Delivery</option>
							<option value="Maintenance">Maintenance</option>
							<option value="Other">Other</option>
						</select>
						<div class="invalid-feedback" id="purposeError"></div>
					</div>

					<!-- Description -->
					<div class="col-12">
						<label class="form-label">Description</label>
						<textarea name="description" class="form-control" rows="3" id="description"
							placeholder="Add additional details (optional)..."></textarea>
							<div class="invalid-feedback" id="descriptionError"></div>
					</div>

				</div>

				<!-- Submit -->
				<div class="mt-4 text-end">
					<button class="btn btn-primary px-4">
						<i class="bi bi-send"></i> Submit Request
					</button>
				</div>

			</div>
		</div>

	</form>

</div>

<%@ include file="components/footer.jsp"%>