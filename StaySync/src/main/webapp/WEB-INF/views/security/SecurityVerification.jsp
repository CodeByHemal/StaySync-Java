<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="components/header.jsp"%>
<div class="col-md-10 p-4">
	<div class="container-fluid p-4">

		<div class="row">

			<!-- LEFT SECTION -->
			<div class="col-lg-12">

				<!-- Verify Visitor Card -->
				<div class="card shadow-sm border-0 mb-4">
					<div class="card-body text-center p-5">

						<h3 class="fw-bold mb-2">Verify Visitor Entry</h3>
						<p class="text-muted">Enter the 6-digit visitor pass code or
							scan the QR code to proceed.</p>

						<div class="row justify-content-center mt-4">
							<form action="${pageContext.request.contextPath}/VerifyVisitor" method="post">
								<div class="input-group col-6">
									<input type="number" name="code" class="form-control"
										placeholder="ENTER PASS CODE">
									<button class="btn btn-primary">Verify</button>
								</div>
							</form>
						</div>
					</div>
				</div>


				<!-- Visitor Identified -->
				<div class="card shadow-sm border-0">

					<div
						class="card-header bg-white d-flex justify-content-between align-items-center">
						<strong class="text-primary">VISITOR IDENTIFIED</strong> <span
							class="badge bg-success">Pre-Authorized</span>
					</div>
					<c:forEach var="v" items="${visitor}">
						<div class="card-body p-4">

							<div class="row justify-content-center">

								<!-- Visitor Profile -->
								<div class="col-md-6 text-center mb-4 mb-md-0">

									<h4 class="fw-bold">${v.visitorName}</h4>
									<p class="text-muted mb-1">
										<i class="bi bi-telephone"></i> +91 ${v.phone}
									</p>

								</div>


							</div>
							<!-- Approve / Deny Buttons -->
							<div class="row mt-4">
								<div class="col-md-6">
									<form action="approveVisitor" method="post">
										<input type="hidden" name="id" value="${v.requestId}">
										<button class="btn btn-primary btn-lg w-100">APPROVE
											ENTRY</button>
									</form>
								</div>
								<div class="col-md-6">
									<form action="deniedVisitor" method="post">
										<input type="hidden" name="id" value="${v.requestId}">
										<button class="btn btn-danger btn-lg w-100">Denied
											ENTRY</button>
									</form>
								</div>
							</div>
					</c:forEach>

				</div>
			</div>

		</div>


	</div>

</div>

</div>

<%@ include file="components/footer.jsp"%>