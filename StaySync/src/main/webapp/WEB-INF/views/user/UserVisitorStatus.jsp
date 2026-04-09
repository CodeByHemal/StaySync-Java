<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Track Visitor Status</h3>
			<p class="text-muted">Monitor and manage your upcoming guest
				requests.</p>
		</div>
	</div>

	<!-- Summary Cards -->
	<div class="row g-3 mb-4">

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">ACTIVE REQUESTS</small>
					<h3 class="fw-bold">04</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">PENDING APPROVAL</small>
					<h3 class="fw-bold text-warning">01</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">APPROVED</small>
					<h3 class="fw-bold text-success">02</h3>
				</div>
			</div>
		</div>

		<div class="col-md-3">
			<div class="card border-0 shadow-sm">
				<div class="card-body">
					<small class="text-muted">TOTAL MONTHLY</small>
					<h3 class="fw-bold">28</h3>
				</div>
			</div>
		</div>

	</div>

	<c:forEach var="v" items="${list}">

		<div class="card shadow-sm border-0 mb-3">
			<div class="card-body">

				<div class="d-flex justify-content-between">

					<!-- LEFT -->
					<div>
						<h5 class="fw-bold mb-1">${v.visitorName}</h5>

						<small class="text-muted"> ${v.visitDatetime} ·
							${v.purpose} </small>

						<p class="mt-2 mb-1 text-muted">${v.description}</p>

						<small class="text-muted"> Phone: ${v.visitorPhone} </small>
					</div>

					<!-- RIGHT -->
					<div class="text-end">

						<!-- STATUS -->
						<span
							class="badge 
                    ${v.status == 'Pending' ? 'bg-warning text-dark' : 
                      v.status == 'Approved' ? 'bg-success' : 
                      'bg-danger'}">

							${v.status} </span>

						<!-- CODE -->
						<c:if test="${v.status == 'Approved'}">
							<div class="mt-2">
								Code: <strong>${v.verificationCode}</strong>
							</div>
						</c:if>

						<!-- ACTIONS -->
						<c:if test="${v.status == 'Pending'}">
							<div class="mt-3">
								<a
									href="${pageContext.request.contextPath}/UpdateVisitorStatus/${v.requestId}/Approved"
									class="btn btn-success btn-sm me-1"> Approve </a> <a
									href="${pageContext.request.contextPath}/UpdateVisitorStatus/${v.requestId}/Denied"
									class="btn btn-danger btn-sm"> Reject </a>
							</div>
						</c:if>

					</div>

				</div>

			</div>
		</div>

	</c:forEach>

</div>

<%@ include file="components/footer.jsp"%>