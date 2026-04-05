<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Create Project</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<div class="container mt-5">

		<div class="card shadow p-4">

			<h3 class="mb-4">Create New Project</h3>

			<form action="AddprojectController" method="post">

				<div class="mb-3">

					<label class="form-label">Project Name</label> <input type="text"
						name="project_name" class="form-control" required>

				</div>

				<div class="mb-3">

					<label class="form-label">Project Location</label> <input
						type="text" name="location" class="form-control" required>

				</div>

				<div class="mb-3">

					<label class="form-label">Start Date</label> <input type="date"
						name="start_date" class="form-control">

				</div>

				<div class="mb-3">

					<label class="form-label">End Date</label> <input type="date"
						name="end_date" class="form-control">

				</div>
				<div class="mb-3">

					<label class="form-label"> Budget</label> <input type="text"
						name="budget" class="form-control">

				</div>
				<div class="mb-3">

					<label class="form-label">statuse</label> <input type="text"
						name="status" class="form-control">

				</div>

				<button type="submit" class="btn btn-success">Create
					Project</button>

				<a href="adminpage.jsp" class="btn btn-secondary"> Back </a>

			</form>

		</div>

	</div>

</body>
</html>