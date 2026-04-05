<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>Worker Dashboard</title>

<!-- Bootstrap 5 -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #eef2f7;
	font-family: 'Segoe UI', sans-serif;
}

/* Navbar */
.navbar {
	background: #1f2937;
}

/* Welcome Header */
.dashboard-header {
	background: #0d6efd;
	color: white;
	padding: 20px;
	border-radius: 10px;
}

/* Cards */
.card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	transition: 0.3s;
}

.card:hover {
	transform: translateY(-5px);
}

/* Task list */
ul {
	padding-left: 20px;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-dark px-4">
		<span class="navbar-brand">🏗 Construction Worker Portal</span>

		<div class="text-white">
			Welcome, <b><%=session.getAttribute("un")%></b>
		</div>

		<a href="index.jsp" class="btn btn-danger btn-sm">Logout</a>

	</nav>

	<div class="container mt-4">

		<!-- Dashboard Header -->

		<div class="dashboard-header mb-4">
			<h4>👷 Worker Dashboard</h4>
			<p>Manage your work and daily construction activities.</p>
		</div>

		<div class="row g-4">

			<!-- Worker Profile -->

			<div class="col-md-4">
				<div class="card p-3">
					<h5>👤 Worker Profile</h5>
					<hr>
					<p>
						<strong>Name:</strong>
						<%=session.getAttribute("un")%></p>
					<p>
						<strong>Role:</strong> Worker
					</p>
					<p>
						<strong>Status:</strong> Active
					</p>
				</div>
			</div>

			<!-- Assigned Project -->

			<div class="col-md-4">
				<div class="card p-3">
					<h5>🏗 Assigned Project</h5>
					<hr>
					<p>
						<strong>Project:</strong> Building Construction
					</p>
					<p>
						<strong>Location:</strong> Site A
					</p>
					<p>
						<strong>Supervisor:</strong> Site Engineer
					</p>
				</div>
			</div>

			<!-- Attendance -->

			<div class="col-md-4">
				<div class="card p-3">
					<h5>📅 Attendance</h5>
					<hr>
					<p>
						<strong>Today Status:</strong> Present
					</p>
					<p>
						<strong>Working Hours:</strong> 8 hrs
					</p>
				</div>
			</div>

			<!-- Today's Tasks -->

			<div class="col-md-6">
				<div class="card p-3">
					<h5>📋 Today's Tasks</h5>
					<hr>
					<ul>
						<li>Brick Laying</li>
						<li>Concrete Mixing</li>
						<li>Material Transport</li>
						<li>Site Cleaning</li>
					</ul>
				</div>
			</div>

			<!-- Safety Instructions -->

			<div class="col-md-6">
				<div class="card p-3">
					<h5>⚠ Safety Instructions</h5>
					<hr>
					<ul>
						<li>Wear safety helmet</li>
						<li>Use gloves and safety boots</li>
						<li>Follow supervisor instructions</li>
						<li>Keep construction area clean</li>
					</ul>
				</div>
			</div>

		</div>

	</div>

</body>
</html>
