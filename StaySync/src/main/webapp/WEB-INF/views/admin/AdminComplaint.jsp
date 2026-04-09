<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<div
		class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
		<div>
			<h3 class="fw-bold mb-1">Complaints</h3>
			<p class="text-muted mb-0">Report issues or track your existing
				service requests.</p>

		</div>

		<div class="d-flex align-items-end gap-2">
			<a href="${pageContext.request.contextPath}/AddComplaint"><button
					class="btn btn-primary shadow-sm">
					<i class="bi bi-plus-lg"></i> Add Complaint
				</button></a>
			<form action="${pageContext.request.contextPath}/AdminComplaint"
				method="get" class="w-80">
				<div class="input-group">
					<input type="text" name="keyword" class="form-control"
						placeholder="Search complaint..." value="${searchText}">

					<button class="btn btn-primary" type="submit">Search</button>
				</div>
			</form>

		</div>
	</div>




	<!-- Tabs -->
	<div class="d-flex justify-content-between align-items-center mb-3">
		<h5 class="fw-semibold mb-0">My Complaints</h5>

		<div>
			<button class="btn btn-primary btn-sm">Active</button>
			<button class="btn btn-outline-secondary btn-sm">Resolved</button>
		</div>
	</div>


	<!-- Complaint Card 1 -->
	<div class="card shadow-sm border-0 mb-4">

		<c:forEach var="c" items="${list}">
			<div class="card-body">
				<div class="d-flex justify-content-between align-items-start">
					<div>
						<h6 class="fw-semibold mb-1">${c.subject }</h6>
						<small class="text-muted"> Filed on ${c.created_at}</small>
					</div>

					<span class="badge bg-primary text-dark">${c.status}</span>
				</div>

				<p class="mt-3 text-muted">${c.description}</p>
				<a
					href="${pageContext.request.contextPath}/UpdateComplaint/${c.complaintId}"><button
						class="btn btn-sm btn-primary">Update</button></a>
				<hr>
			</div>
		</c:forEach>
	</div>

</div>
<%@ include file="components/footer.jsp"%>