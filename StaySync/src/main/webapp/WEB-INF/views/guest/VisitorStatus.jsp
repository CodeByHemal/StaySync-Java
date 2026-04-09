<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<c:forEach var="v" items="${list}">
		<div class="card shadow-sm mb-3">
			<div class="card-body d-flex justify-content-between">

				<div>
					<h6 class="fw-bold">${v.visitorName}</h6>
					<small>${v.visitDatetime} · ${v.purpose}</small>
					<p>${v.description}</p>
				</div>

				<div class="text-end">

					<span
						class="badge 
                ${v.status == 'Pending' ? 'bg-warning' : 
                  v.status == 'Accepted' ? 'bg-success' : 'bg-danger'}">

						${v.status} </span>

					<c:if test="${v.status == 'Approved'}">
						<div class="mt-2">
							Code: <strong>${v.verificationCode}</strong>
						</div>
					</c:if>

				</div>

			</div>
		</div>

	</c:forEach>
</div>
<%@ include file="components/footer.jsp"%>