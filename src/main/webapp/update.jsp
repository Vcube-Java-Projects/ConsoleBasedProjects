<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.model.*,com.dao.*,com.connection.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f6f9;
}

.card {
	border-radius: 12px;
}

.header-title {
	font-weight: 600;
}
</style>

</head>
<body>

	<%
	Daoclass d = new Daoclass();
	Updatemodel up = d.getbyusername(request.getParameter("id"));
	%>

	<div class="container mt-5">

		<div class="row justify-content-center">

			<div class="col-md-8">

				<div class="card shadow-lg">

					<div class="card-header bg-dark text-white text-center">
						<h3 class="header-title">Update Employee Details</h3>
					</div>

					<div class="card-body">

						<p class="text-end text-muted">
				Welcome <strong><%=session.getAttribute("un")%></strong>
						</p>

						<form action="UpdateEmployeController" method="post">

							

							<div class="row">

								<div class="col-md-6 mb-3">
									<label class="form-label">Name</label> <input type="text"
										class="form-control" name="name" value="<%=up.getName()%>">
								</div>

								<div class="col-md-6 mb-3">
									<label class="form-label">Email</label> <input type="email"
										class="form-control" name="email" value="<%=up.getEmail()%>">
								</div>

							</div>


							<div class="row">

								<div class="col-md-6 mb-3">
									<label class="form-label">Password</label> <input
										type="password" class="form-control" name="password"
										value="<%=up.getPassword()%>">
								</div>

								<div class="col-md-6 mb-3">
									<label class="form-label">Role</label> <input type="text"
										class="form-control" name="role" value="<%=up.getRole()%>">
								</div>

							</div>


							<div class="row">

								<div class="col-md-6 mb-3">
									<label class="form-label">Phone</label> <input type="text"
										class="form-control" name="phone" value="<%=up.getPhone()%>">
								</div>

								<div class="col-md-6 mb-3">
									<label class="form-label">Salary</label> <input type="text"
										class="form-control" name="salary" value="<%=up.getSalary()%>">
								</div>

							</div>


							<div class="mb-3">
								<label class="form-label">Address</label>
								<textarea class="form-control" name="address" rows="3"><%=up.getAddress()%></textarea>
							</div>


							<div class="d-flex justify-content-between">

								<a href="adminpage.jsp" class="btn btn-secondary"> Back </a>

								<button type="submit" class="btn btn-success">Update
									Employee</button>

							</div>

						</form>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>