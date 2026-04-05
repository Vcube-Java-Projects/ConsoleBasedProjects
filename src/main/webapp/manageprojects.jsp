<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.dao.Daoclass,com.model.ModelProject"%>

<%
if (session.getAttribute("un") == null) {
	response.sendRedirect("login.jsp");
}

Daoclass dao = new Daoclass();
List<ModelProject> projects = dao.getAllProjects();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Manage Projects</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>

/* Background */
body {
	background-image: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)),
		url("https://images.unsplash.com/photo-1503387762-592deb58ef4e");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	min-height: 100vh;
}

/* Glass card */
.card {
	border-radius: 15px;
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(6px);
}

/* Navbar */
.navbar {
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.4);
}

/* Header */
.page-header {
	color: white;
	text-align: center;
	margin-bottom: 30px;
}

.page-header h2 {
	font-weight: 700;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

		<div class="container">

			<a class="navbar-brand fw-bold"> <i class="bi bi-building"></i>
				ConstructIQ
			</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#nav">

				<span class="navbar-toggler-icon"></span>

			</button>

			<div class="collapse navbar-collapse" id="nav">

				<ul class="navbar-nav ms-auto">

					<li class="nav-item"><a class="nav-link" href="adminpage.jsp">
							<i class="bi bi-speedometer2"></i> Dashboard
					</a></li>

					<li class="nav-item"><a class="nav-link"
						href="createproject.jsp"> <i class="bi bi-plus-circle"></i>
							Create Project
					</a></li>

					<li class="nav-item"><a class="nav-link"
						href="manage_projects.jsp"> <i class="bi bi-pencil-square"></i>
							Update Projects
					</a></li>

					<li class="nav-item"><a class="nav-link active"
						href="manage_projects.jsp"> <i class="bi bi-list-check"></i>
							View Projects
					</a></li>

					<li class="nav-item"><a class="nav-link text-danger"
						href="login.jsp"> <i class="bi bi-box-arrow-right"></i> Logout
					</a></li>

				</ul>

			</div>

		</div>

	</nav>


	<div class="container mt-5">

		<!-- Page Header -->

		<div class="page-header">

			<h2>Project Management Panel</h2>

			<p>Manage construction projects, schedules and locations</p>

		</div>


		<div class="card shadow p-4">

			<div class="d-flex justify-content-between mb-3">

				<h4>
					<i class="bi bi-building"></i> All Projects
				</h4>

				<a href="createproject.jsp" class="btn btn-success"> <i
					class="bi bi-plus-circle"></i> Create Project

				</a>

			</div>

			<div class="table-responsive">

				<table class="table table-bordered table-hover text-center">

					<thead class="table-dark">

						<tr>

							<th>ID</th>
							<th>Project Name</th>
							<th>Location</th>
							<th>Start Date</th>
							<th>End Date</th>
							<th>Status</th>
							<th>Actions</th>

						</tr>

					</thead>

					<tbody>

						<%
						for (ModelProject p : projects) {
						%>

						<tr>

							<td><%=p.getProject_id()%></td>

							<td><%=p.getProject_name()%></td>

							<td><%=p.getLocation()%></td>

							<td><%=p.getStart_date()%></td>

							<td><%=p.getEnd_date()%></td>
                             <td><%=p.getStatus() %></td>

							<td><a href="EditProjectController?id=<%=p.getProject_id()%>"
								class="btn btn-sm btn-warning"> <i
									class="bi bi-pencil-square"></i>

							</a> <a href="DelprojectController?id=<%=p.getProject_id()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('Delete Project?')"> <i
									class="bi bi-trash"></i>

							</a></td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>