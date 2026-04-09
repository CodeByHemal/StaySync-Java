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

			<div class="col-md-2 bg-white border-end min-vh-80 p-3">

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
						class="nav-link ${activePage == 'Request' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/VisitorRequest">Visitor Request</a>
					</li>

					<li class="nav-item"><a
						class="nav-link ${activePage == 'Status' ? 'active bg-primary bg-opacity-10 rounded text-primary' : 'text-dark'}"
						href="${pageContext.request.contextPath}/VisitorStatus">Visitor
							Status</a></li>

				</ul>

			</div>