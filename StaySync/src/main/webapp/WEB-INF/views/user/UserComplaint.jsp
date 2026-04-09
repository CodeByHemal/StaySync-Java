<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">

	<!-- Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">My Complaints</h3>
		</div>

		<!-- ✅ Add Complaint Button -->
		<a href="${pageContext.request.contextPath}/AddUserComplaint"
			class="btn btn-primary"> <i class="bi bi-plus-circle"></i> Add
			Complaint
		</a>
		<div>
			<button class="btn btn-primary btn-sm">Active</button>
			<button class="btn btn-outline-secondary btn-sm">Resolved</button>
		</div>
	</div>

	<c:forEach var="c" items="${list}">
		<div class="card shadow-sm border-0 mb-4" style="border-radius: 14px;">

			<div class="card-body">

				<!-- Top Section -->
				<div class="d-flex justify-content-between align-items-start">

					<!-- Left -->
					<div>
						<h6 class="fw-bold mb-1">${c.subject}</h6>
						<small class="text-muted"> <i class="bi bi-calendar-event"></i>
							${c.created_at}
						</small>
					</div>

					<!-- Status Badge -->
					<span
						class="badge 
                    ${c.status == 'Pending' ? 'bg-warning text-dark' : 
                      c.status == 'Resolved' ? 'bg-success' : 
                      'bg-primary'}">
						${c.status} </span>

				</div>

				<!-- Description -->
				<p class="mt-3 text-muted mb-3" style="line-height: 1.6;">
					${c.description}</p>

				<!-- Footer -->
				<div class="d-flex justify-content-between align-items-center">

					<!-- Complaint Type -->
					<span class="badge bg-light text-dark"> <i class="bi bi-tag"></i>
						${c.complaintType}
					</span>

					<!-- Actions -->
					<div>
						<a
							href="${pageContext.request.contextPath}/UpdateUserComplaint/${c.complaintId}"
							class="btn btn-sm btn-outline-primary"> <i
							class="bi bi-pencil"></i> Update
						</a>
					</div>

				</div>

			</div>

		</div>
	</c:forEach>

</div>
<%@ include file="components/footer.jsp"%>