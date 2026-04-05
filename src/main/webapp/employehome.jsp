<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Employee Dashboard</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
body {
	background: #eef1f5;
	font-family: 'Poppins', sans-serif;
}

/* Navbar */
.navbar {
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}

.navbar-brand {
	font-weight: 600;
	font-size: 22px;
}

/* Welcome Section */
.dashboard-header {
	background: linear-gradient(135deg, #1f2937, #4b5563);
	color: white;
	padding: 40px;
	border-radius: 12px;
	text-align: center;
	margin-bottom: 40px;
}

/* Cards */
.dashboard-card {
	border: none;
	border-radius: 15px;
	padding: 20px;
	transition: all .3s ease;
	background: white;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
}

.dashboard-card:hover {
	transform: translateY(-8px);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
}

.card-title {
	font-weight: 600;
}

.btn {
	border-radius: 25px;
	padding: 8px 20px;
}

/* Icon Circle */
.icon-circle {
	width: 60px;
	height: 60px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: auto;
	font-size: 28px;
	color: white;
	margin-bottom: 15px;
}

.project-icon {
	background: #0d6efd;
}

.task-icon {
	background: #198754;
}

.attendance-icon {
	background: #ffc107;
}
</style>

</head>

<body>

	<!-- Navbar Start -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

		<div class="container-fluid">

			<a class="navbar-brand" href="#">BuildUp</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">

				<span class="navbar-toggler-icon"></span>

			</button>

			<div class="collapse navbar-collapse" id="navbarNav">

				<ul class="navbar-nav ms-auto">

					<li class="nav-item"><a class="nav-link active"
						href="employee_home.jsp">Home</a></li>

					<li class="nav-item"><a class="nav-link"
						href="view_projects.jsp">View Projects</a></li>

					<li class="nav-item"><a class="nav-link" href="add_task.jsp">Add
							Task</a></li>

					<li class="nav-item"><a class="nav-link" href="attendance.jsp">Attendance</a>
					</li>

					<li class="nav-item"><a class="nav-link text-danger"
						href="LogoutController">Logout</a></li>

				</ul>

			</div>

		</div>

	</nav>

	<!-- Dashboard Content -->

	<div class="container mt-5">

		<div class="dashboard-header">

			<h2>
				Welcome
				<%=session.getAttribute("un")%>
			</h2>

			<p class="mb-0">Employee Dashboard</p>

		</div>

		<div class="row g-4">

			<!-- Assigned Projects -->

			<div class="col-md-4">

				<div class="dashboard-card text-center">

					<div class="icon-circle project-icon">📁</div>

					<h5 class="card-title">Assigned Projects</h5>

					<p>View the projects assigned to you.</p>

					<a href="view_projects.jsp" class="btn btn-primary"> View Projects </a>

				</div>

			</div>

			<!-- Add Task -->

			<div class="col-md-4">

				<div class="dashboard-card text-center">

					<div class="icon-circle task-icon">📝</div>

					<h5 class="card-title">Add Task</h5>

					<p>Create and manage project tasks.</p>

					<a href="add_task.jsp" class="btn btn-success"> Add Task </a>

				</div>

			</div>

			<!-- Attendance -->

			<div class="col-md-4">

				<div class="dashboard-card text-center">

					<div class="icon-circle attendance-icon">📅</div>

					<h5 class="card-title">Attendance</h5>

					<p>Mark worker attendance.</p>

					<a href="Attendance.jsp" class="btn btn-warning"> Mark
						Attendance </a>

				</div>

			</div>

		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>