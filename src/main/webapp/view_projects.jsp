<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.model.*,com.dao.*,com.connection.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Assigned Projects</title>

<style>
body {
	font-family: Arial;
	background-color: #f4f4f4;
}

h2 {
	text-align: center;
}

table {
	margin: auto;
	border-collapse: collapse;
	width: 80%;
	background: white;
}

th, td {
	padding: 10px;
	text-align: center;
	border: 1px solid #ddd;
}

th {
	background-color: #4CAF50;
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

a {
	text-decoration: none;
	color: white;
	background: #2196F3;
	padding: 6px 10px;
	border-radius: 4px;
}
</style>

</head>

<body>
	<%
	Integer uidObj = (Integer) session.getAttribute("uid");

	if (uidObj == null) {
		response.sendRedirect("login.jsp");
		return;
	}

	int uid = uidObj;

	Daoclass d = new Daoclass();
	List<ModelProject> list = d.getProjectsByEmployee(uid);
	%>

	<h2>Assigned Projects</h2>

	<table>

		<tr>
			<th>Project Name</th>
			<th>Location</th>
			<th>Start Date</th>
			<th>End Date</th>
			<th>Status</th>
		</tr>
		<%
		if (list != null && !list.isEmpty()) {
			for (ModelProject p : list) {
		%>

		<tr>
		<tr>
    <td><%=p.getProject_name()%></td>
    <td><%=p.getLocation()%></td>
    <td><%=p.getStart_date()%></td>
    <td><%=p.getEnd_date()%></td>
    <td><%=p.getStatus()%></td>

			
		</tr>

		<%
		}
		} else {
		%>

		<tr>
			<td colspan="6">No Projects Assigned</td>
		</tr>

		<%
		}
		%>
	</table>

	<br>
	<br>

	<div style="text-align: center;">
		<a href="employehome.jsp">Back to Dashboard</a>
	</div>

</body>
</html>