<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*,com.dao.Daoclass,com.model.Modeluser,com.model.ModelProject"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Task</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

*{
font-family: 'Poppins', sans-serif;
}

body{
height:100vh;
background: linear-gradient(135deg,#667eea,#764ba2);
display:flex;
justify-content:center;
align-items:center;
}

.card{
border-radius:20px;
border:none;
backdrop-filter: blur(10px);
box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

.card-header{
border-top-left-radius:20px !important;
border-top-right-radius:20px !important;
text-align:center;
font-weight:600;
letter-spacing:1px;
}

.form-control, .form-select{
border-radius:10px;
padding:10px;
}

.form-control:focus,
.form-select:focus{
border-color:#764ba2;
box-shadow:0 0 5px rgba(118,75,162,0.5);
}

.btn-success{
border-radius:10px;
padding:10px;
font-weight:500;
transition:0.3s;
}

.btn-success:hover{
background:#28a745;
transform:scale(1.03);
}

label{
font-weight:500;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card">

<div class="card-header bg-dark text-white">
<h4><i class="bi bi-list-check"></i> Add New Task</h4>
</div>

<div class="card-body">

<form action="TaskController" method="post">

<!-- Task Name -->

<div class="mb-3">
<label class="form-label"><i class="bi bi-pencil-square"></i> Task Name</label>
<input type="text" name="task_name" class="form-control" placeholder="Enter task name" required>
</div>


<!-- Project Dropdown -->

<div class="mb-3">
<label class="form-label"><i class="bi bi-kanban"></i> Select Project</label>

<select name="project_id" class="form-select" required>

<option value="">Select Project</option>

<%
Daoclass dao = new Daoclass();
List<ModelProject> projects = dao.getAllProjects();

for(ModelProject p : projects){
%>

<option value="<%=p.getProject_id()%>">
<%=p.getProject_name()%>
</option>

<%
}
%>

</select>

</div>


<!-- Worker Dropdown -->

<div class="mb-3">
<label class="form-label"><i class="bi bi-person-workspace"></i> Assign Worker</label>

<select name="assigned_to" class="form-select" required>

<option value="">Select Worker</option>

<%
List<Modeluser> workers = dao.getWorkers();

for(Modeluser w : workers){
%>

<option value="<%=w.getUserId()%>">
<%=w.getName()%>
</option>

<%
}
%>

</select>

</div>
<!-- starting -->

<div class="mb-3">
<label class="form-label"><i class="bi bi-calendar-event"></i> starting</label>
<input type="date" name="starting" class="form-control">
</div>


<!-- Deadline -->

<div class="mb-3">
<label class="form-label"><i class="bi bi-calendar-event"></i> Deadline</label>
<input type="date" name="Deadline" class="form-control">
</div>


<!-- Submit Button -->

<button type="submit" class="btn btn-success w-100">
<i class="bi bi-check-circle"></i> Create Task
</button>

</form>

</div>

</div>

</div>

</div>

</div>

</body>
</html>