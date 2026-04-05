<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.dao.Daoclass"%>

<%
Daoclass dao = new Daoclass();
int totalUsers = dao.selectAllUser().size();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Admin Dashboard | ConstructIQ</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>

/* Hero Background */
body {
	background-image: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)),
		url("https://images.unsplash.com/photo-1503387762-592deb58ef4e");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	min-height: 100vh;
	color: white;
}

/* Glass Dashboard Card */
.card {
	border-radius: 15px;
	background: rgba(255, 255, 255, 0.95);
	color: black;
	transition: 0.3s;
}

.card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
}

/* Navbar */
.navbar {
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.4);
}

/* Dashboard Title */
.dashboard-title {
	font-weight: 700;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-dark bg-dark">

		<div class="container">

			<a class="navbar-brand fw-bold">
				<i class="bi bi-building"></i>
				ConstructIQ Admin Panel
			</a>

			<div class="d-flex align-items-center text-white">

				<span class="me-3">
					Welcome <strong><%=session.getAttribute("un")%></strong>
				</span>

				<a href="LogoutController" class="btn btn-danger btn-sm">
					<i class="bi bi-box-arrow-right"></i> Logout
				</a>

			</div>

		</div>

	</nav>


	<div class="container mt-5">

		<h2 class="mb-4 dashboard-title">Admin Dashboard</h2>

		<!-- Dashboard Cards -->

		<div class="row g-4">

			<!-- Employees -->

			<div class="col-md-4">

				<div class="card shadow text-center p-4">

					<i class="bi bi-people fs-1 text-primary"></i>

					<h5>Total Employees</h5>

					<h3><%=totalUsers%></h3>

				</div>

			</div>

			<!-- Projects -->

			<div class="col-md-4">

				<div class="card shadow text-center p-4">

					<i class="bi bi-building fs-1 text-success"></i>

					<h5>Projects</h5>

					<h3>Manage</h3>

				</div>

			</div>

			<!-- Tasks -->

			<div class="col-md-4">

				<div class="card shadow text-center p-4">

					<i class="bi bi-list-check fs-1 text-warning"></i>

					<h5>Tasks</h5>

					<h3>Manage</h3>

				</div>

			</div>

		</div>


		<hr class="mt-5">

		<!-- Module Navigation -->

		<div class="row text-center mt-4">

			<div class="col-md-4">

				<a href="employes.jsp" class="btn btn-primary w-100 btn-lg">
					<i class="bi bi-people"></i> Manage Employees
				</a>

			</div>

			<div class="col-md-4">

				<a href="manageprojects.jsp" class="btn btn-success w-100 btn-lg">
					<i class="bi bi-building"></i> Manage Projects
				</a>

			</div>

			<div class="col-md-4">

				<a href="managetasks.jsp" class="btn btn-warning w-100 btn-lg">
					<i class="bi bi-list-check"></i> Manage Tasks
				</a>

			</div>

		</div>

	</div>

</body>
</html>