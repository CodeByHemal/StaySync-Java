<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">

	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Announcements Notices</h3>
			<p class="text-muted mb-0">Create, schedule, and manage alerts
				for your community.</p>
		</div>

		<div class="d-flex align-items-end gap-2">
			<a href="${pageContext.request.contextPath}/AddNotice"><button
					class="btn btn-primary shadow-sm">
					<i class="bi bi-plus-lg"></i> Add Notice
				</button></a>

		</div>
	</div>

	<div class="row g-4">


		<!-- RIGHT: History & Active Alerts -->
		<div class="col-lg-12">
			<div class="card border-0 shadow-sm">

				<div
					class="card-header bg-white d-flex justify-content-between align-items-center">
					<span class="fw-semibold">History Active Alerts</span>

					<form action="${pageContext.request.contextPath}/AdminAnnouncement"
						method="get" class="w-50 mb-3">
						<div class="input-group">
							<span class="input-group-text bg-white"> <i
								class="bi bi-search"></i>
							</span> <input type="text" name="keyword" class="form-control"
								placeholder="Search notice..." value="${searchText}">

							<button class="btn btn-primary" type="submit">Search</button>
						</div>
					</form>
				</div>

				<div class="card-body p-0">

					<!-- Notice Item -->
					<c:forEach var="n" items="${list}">
						<div class="p-3 border-bottom">
							<div class="d-flex justify-content-between">
								<div>
									<h6 class="fw-semibold mb-1">${n.subject}</h6>
									<span class="badge bg-primary-subtle text-primary">
										${n.audience} </span> <small class="text-muted ms-2"> Posted
										On ${n.noticeDate} - ${n.noticeTime} AM </small>
									<p class="text-muted small mt-2 mb-0">${n.message}</p>
								</div>

								<div class="text-muted">
									<a href="UpdateNotice/${n.noticeId}"><i
										class="bi bi-pencil me-2"></i></a> <a
										href="UpdateNotice/${n.noticeId}"> <i class="bi bi-trash"></i></a>
								</div>
							</div>
						</div>
					</c:forEach>

				</div>

				<!-- Pagination -->
				<div
					class="card-footer d-flex justify-content-between align-items-center">
					<small class="text-muted"> Showing 1–4 of 24 notices </small>

					<nav>
						<ul class="pagination pagination-sm mb-0">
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

	</div>

	<!-- Toast Success (Optional UI Element) 
	<div class="position-fixed bottom-0 end-0 p-4">
		<div class="alert alert-dark shadow">
			<strong>Notice Scheduled Successfully</strong><br> <small>Residents
				will be notified on Oct 28 at 09:00 AM.</small>
		</div>
	</div>-->

</div>

<%@ include file="components/footer.jsp"%>