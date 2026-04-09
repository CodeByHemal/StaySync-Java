<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StaySync | Add Notice</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

</head>

<body>

	<div class="container mt-4">
		<div class="row justify-content-center">
			<div class="col-lg-6">

				<div class="card shadow-sm border-0">

					<div class="card-header bg-white fw-semibold">
						<i class="bi bi-megaphone text-primary"></i> Create New Notice
					</div>

					<div class="card-body">

						<form id="noticeForm"
							action="${pageContext.request.contextPath}/SaveNotice"
							method="post">
							<c:if test="${mode == 'update'}">
								<input type="hidden" name="noticeId" id="note_id"
									value="${note.noticeId}">
							</c:if>
							<!-- Subject -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Subject Title</label> <input
									type="text" name="subject" class="form-control" id="subject"
									value="${mode == 'update' ? note.subject : ''}"
									placeholder="e.g., Annual Water Tank Maintenance" >
									<div class="invalid-feedback" id="subjectError"></div>
							</div>

							<!-- Target Audience -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Target Audience</label>

								<div class="form-check">
									<input class="form-check-input" type="radio" name="audience"
										value="All"
										${mode == 'update' && note.audience == 'All' ? 'checked' : ''}>
									<label class="form-check-label">All</label>
								</div>

								<div class="form-check">
									<input class="form-check-input" type="radio" name="audience"
										value="Resident"
										${mode == 'update' && note.audience == 'Resident' ? 'checked' : ''}>
									<label class="form-check-label">Residents</label>
								</div>

								<div class="form-check">
									<input class="form-check-input" type="radio" name="audience"
										value="Security"
										${mode == 'update' && note.audience == 'Security' ? 'checked' : ''}>
									<label class="form-check-label">Security</label>
								</div>
								<div class="invalid-feedback d-block" id="audienceError"></div>
							</div>

							<!-- Message -->
							<div class="mb-3">
								<label class="form-label fw-semibold">Message Content</label>
								<textarea 	id="message" name="message" class="form-control" rows="5"
									placeholder="Type your announcement here..." >${note.message}</textarea>
									<div class="invalid-feedback" id="messageError"></div>
							</div>

							<!-- Date & Time -->
							<div class="row g-3 mb-3">

								<div class="col-md-6">
									<label class="form-label fw-semibold">Schedule Date</label> <input
										type="date" name="noticeDate" class="form-control" id="noticeDate"
										value="${mode == 'update' ? note.noticeDate : ''}" >
								</div>

								<div class="col-md-6">
									<label class="form-label fw-semibold">Time</label> <input
										type="time" name="noticeTime" class="form-control"  id="noticeTime"
										value="${mode == 'update' ? note.noticeTime : ''}" >
										<div class="invalid-feedback" id="timeError"></div>
								</div>

							</div>

							<!-- Button -->
							<div class="d-grid">
								<button type="submit" class="btn btn-primary">
									<i class="bi bi-send"></i> Publish Notice
								</button>
							</div>

						</form>

					</div>

				</div>

			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="${pageContext.request.contextPath}/resources/validation/NoticeFormValidation.js"></script>
</body>
</html>