<%@ page import="java.util.*,com.dao.Daoclass,com.model.Modeluser"%>

<%
Daoclass dao = new Daoclass();
List<Modeluser> list = dao.selectAllUser();
%>

<!DOCTYPE html>
<html>
<head>
<title>Employees</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
body {
	background-image: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
		url("https://images.unsplash.com/photo-1503387762-592deb58ef4e");
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
}

.card {
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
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

h3 {
	font-weight: 600;
}
</style>

</head>

<body>

	<div class="container mt-5">

		<div class="card">

			<div
				class="card-header bg-dark text-white d-flex justify-content-between align-items-center">

				<h3 class="mb-0">
					<i class="bi bi-people-fill"></i> Employee Details
				</h3>

				<!-- ADD EMPLOYEE BUTTON -->

				<a href="Register.jsp" class="btn btn-success btn-sm"> <i
					class="bi bi-person-plus"></i> Add Employee
				</a>

			</div>

			<div class="card-body">

				<table class="table table-bordered table-hover table-striped">

					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Email</th>
						<th>Role</th>
						<th>Phone</th>
						<th>Salary</th>
						<th>Action</th>
					</tr>

					<%
					for (Modeluser m : list) {
					%>

					<tr>

						<td><%=m.getUserId()%></td>
						<td><%=m.getName()%></td>
						<td><%=m.getEmail()%></td>
						<td><%=m.getRole()%></td>
						<td><%=m.getPhone()%></td>
						<td><%=m.getSalary()%></td>

						<td>

							<div class="d-flex justify-content-center gap-2">

								<a href="update.jsp?id=<%=m.getName()%>"
									class="btn btn-warning btn-sm"> <i
									class="bi bi-pencil-square"></i> Edit

								</a> <a href="DelController?id=<%=m.getUserId()%>"
									class="btn btn-danger btn-sm"
									onclick="return confirm('Are you sure?')"> <i
									class="bi bi-trash"></i>

								</a>

							</div>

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