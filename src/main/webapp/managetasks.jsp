<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.model.TasksModel,com.dao.Daoclass"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Tasks</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>
body {
	background: linear-gradient(135deg, #dfe9f3, #ffffff);
	min-height: 100vh;
}

.card {
	box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
	border-radius: 10px;
}

h2 {
	font-weight: 600;
}
</style>

</head>

<body>

	<div class="container mt-5">

		<div class="card">

			<div
				class="card-header bg-dark text-white d-flex justify-content-between">

				<h4>Task Management</h4>

				<a href="add_task.jsp" class="btn btn-success"> <i
					class="bi bi-plus-circle"></i> Add Task
				</a>

			</div>

			<div class="card-body">

				<%
				Daoclass d = new Daoclass();
				List<TasksModel> list = d.getAlltasks();
				%>

				<table class="table table-bordered table-hover text-center">

					<thead class="table-dark">

						<tr>
							<th>Task ID</th>
							<th>Project ID</th>
							<th>Assigned To</th>
							<th>Task Name</th>
							<th>Status</th>
							<th>Start Date</th>
							<th>End Date</th>
							<th>Action</th>
						</tr>

					</thead>

					<tbody>

						<%
						for (TasksModel t : list) {
						%>

						<tr>

							<td><%=t.getTask_id()%></td>

							<td><%=t.getProject_id()%></td>

							<td><%=t.getAssigned_to()%></td>

							<td><%=t.getTask_name()%></td>

							<td>
								<%
								if (t.getStatus().equals("PENDING")) {
								%> <span class="badge bg-warning text-dark">PENDING</span> <%
 } else if (t.getStatus().equals("IN_PROGRESS")) {
 %> <span class="badge bg-primary">IN PROGRESS</span> <%
 } else {
 %> <span class="badge bg-success">COMPLETED</span> <%
 }
 %>

							</td>

							<td><%=t.getStart_date()%></td>

							<td><%=t.getEnd_date()%></td>

							<td><a href="EditTaskController?id=<%=t.getTask_id()%>"
								class="btn btn-warning btn-sm"> <i
									class="bi bi-pencil-square"></i>
							</a> <a href="DeleteTaskController?id=<%=t.getTask_id()%>"
								class="btn btn-danger btn-sm"
								onclick="return confirm('Delete this task?')"> <i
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

</body>
</html>