
	
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>StaySync | ${activePage}</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<div class="container-fluid">

		<div class="row">

			<div class="col-md-2 bg-white border-end min-vh-100 p-3">

				<ul class="nav flex-column gap-2">

					<li class="nav-item mb-3">
						<div class="d-flex align-items-center gap-2">
							<div
								class="bg-primary text-white rounded-3 d-flex align-items-center justify-content-center"
								style="width: 36px; height: 36px;">
								<i class="bi bi-buildings"></i>
							</div>
							<span class="fw-bold">StaySync</span>
						</div>
					</li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Dashboard' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserDashboard">Dashboard</a>
					</li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Complaint' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserComplaint">Complaints</a>
					</li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Facility' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserFacility">Facilities</a>
					</li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Payment' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserPayment">Payment</a></li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Announcement' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserAnnouncement">Announcements</a>
					</li>
					<li class="nav-item"><a
						class="nav-link ${activePage == 'VisitorStatus' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/UserVisitorStatus">Visitor
							Status</a></li>

				</ul>

				<div class="position-absolute bottom-0 p-3">
					<div class="d-flex align-items-center gap-2">
						<a href="${pageContext.request.contextPath}/editProfile"><img
							src="data:image/jpeg;base64,${sessionScope.profile}"
							width="45px" height="45px" class="rounded-circle"></a>

						<div>
							<small class="fw-semibold">${sessionScope.name}</small><br> <small
								class="text-muted">${sessionScope.role}</small>
						</div>

					</div>
					
					<!-- Logout Button -->
					<a href="${pageContext.request.contextPath}/logout"
						class="btn btn-outline-danger btn-sm w-100 mt-3"> <i
						class="bi bi-box-arrow-right"></i> Logout
					</a>
				</div>

			</div>