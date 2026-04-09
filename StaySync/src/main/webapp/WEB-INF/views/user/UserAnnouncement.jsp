<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<!-- Page Header -->
	<div class="d-flex justify-content-between align-items-center mb-4">
		<div>
			<h3 class="fw-bold mb-1">Notices & Announcements</h3>
			<p class="text-muted">Stay updated with the latest community news
				and alerts.</p>
		</div>

		<div class="d-flex gap-2">
			<form method="get"
				action="${pageContext.request.contextPath}/UserAnnouncement">
				<div class="input-group" style="width: 250px;">
					<span class="input-group-text bg-white"> <i
						class="bi bi-search"></i>
					</span> <input type="text" name="search" value="${searchText}"
						class="form-control" placeholder="Search notices...">
				</div>
			</form>

		</div>
	</div>

	<!-- Notice Card 1 -->
	<c:forEach var="n" items="${list}">
		<div class="card border-0 shadow-sm mb-4">
			<div class="card-body">

				<div class="d-flex gap-3">
					<div class=" bg-opacity-10 rounded p-3">
						<i class="bi bi-megaphone"></i>
					</div>

					<div>
						<div class="d-flex align-items-center gap-2">
							<h5 class="fw-bold mb-0">${n.subject }</h5>
							<span class="badge bg-primary">NEW</span>
						</div>

						<small class="text-muted"> Posted on ${n.noticeDate} - ${n.noticeTime}
							</small>

						<p class="mt-3 text-muted"> ${n.message} </p>


					</div>
				</div>

			</div>
		</div>
	</c:forEach>
</div>

<%@ include file="components/footer.jsp"%>