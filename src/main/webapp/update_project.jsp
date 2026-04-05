<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.model.*,com.dao.*,com.connection.*"%>

<%

Daoclass d= new Daoclass();
ModelProject p = (ModelProject)request.getAttribute("project");

%>

<!DOCTYPE html>
<html>
<head>

<title>Edit Project</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

</head>

<body>

<div class="container mt-5">

<h2>Edit Project</h2>

<form action="UpdateProjectController" method="post">

<input type="hidden" name="project_id" value="<%=p.getProject_id()%>">

<input class="form-control mb-3" name="project_name"
value="<%=p.getProject_name()%>">

<input class="form-control mb-3" name="location"
value="<%=p.getLocation()%>">

<input class="form-control mb-3" type="date" name="start_date"
value="<%=p.getStart_date()%>">

<input class="form-control mb-3" type="date" name="end_date"
value="<%=p.getEnd_date()%>">

<input class="form-control mb-3" name="budget"
value="<%=p.getBudget()%>">

<select class="form-control mb-3" name="status">

<option <%=p.getStatus().equals("PLANNING")?"selected":""%>>PLANNING</option>
<option <%=p.getStatus().equals("ONGOING")?"selected":""%>>ONGOING</option>
<option <%=p.getStatus().equals("COMPLETED")?"selected":""%>>COMPLETED</option>

</select>

<button class="btn btn-success">Update Project</button>

</form>

</div>

</body>
</html>