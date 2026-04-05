<%@ page import="java.util.*,com.dao.Daoclass,com.model.ModelProject"%>

<%
Daoclass dao = new Daoclass();
List<ModelProject> list = dao.getAllProjects();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Projects</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
body {
	height: 100vh;
	background: linear-gradient(135deg, #4facfe, #00f2fe);
	font-family: Arial, Helvetica, sans-serif;
}

.main-card {
	margin-top: 60px;
	border-radius: 12px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
}

.table th {
	background: #212529;
	color: white;
	text-align: center;
}

.table td {
	text-align: center;
	vertical-align: middle;
}

.title {
	font-weight: 600;
	letter-spacing: 1px;
}
</style>

</head>

<body>

	<div class="container">

		<div class="card main-card">

			<div
				class="card-header bg-dark text-white d-flex justify-content-between align-items-center">

				<h4 class="title mb-0">
					<i class="bi bi-kanban-fill"></i> Project Details
				</h4>

			</div>

			<div class="card-body">

				<table class="table table-bordered table-hover table-striped">

					<tr>
						<th>ID</th>
						<th>Project Name</th>
						<th>Location</th>
						<th>Status</th>
					</tr>

					<%
					for (ModelProject p : list) {
					%>

					<tr>

						<td><%=p.getProject_id()%></td>
						<td><%=p.getProject_name()%></td>
						<td><%=p.getLocation()%></td>

						<td>
							<%
							String status = p.getStatus();

							if (status.equalsIgnoreCase("Active")) {
							%> <span class="badge bg-success"><%=status%></span> <%
 } else if (status.equalsIgnoreCase("Pending")) {
 %> <span class="badge bg-warning text-dark"><%=status%></span> <%
 } else {
 %> <span class="badge bg-secondary"><%=status%></span> <%
 }
 %>

						</td>

					</tr>

					<%
					}
					%>

				</table>

			</div>

		</div>

	</div>

</body>
</html>