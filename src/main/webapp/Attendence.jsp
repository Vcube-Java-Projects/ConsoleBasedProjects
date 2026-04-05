<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.Daoclass,com.model.AttendanceModel"%>

<form action="attendance" method="post">

	<input type="hidden" name="user_id"
		value="<%=session.getAttribute("uid")%>">

	<div class="mb-3">
		<label>Project</label> <select name="project_id" class="form-control">

			<%
			session.getAttribute("uid");
			Daoclass dao = new Daoclass();
			List<AttendanceModel> list = dao.getAllAttendance();

			for (AttendanceModel p : list) {
			%>

			<option value="<%=p.getProjectId()%>"><%=p.getProjectId()%></option>

			<%
			}
			%>

		</select>
	</div>

	<div class="mb-3">
		<label>Date</label> <input type="date" name="attendance_date"
			class="form-control">
	</div>

	<div class="mb-3">
		<label>Status</label> <select name="status" class="form-control">
			<option value="PRESENT">Present</option>
			<option value="ABSENT">Absent</option>
		</select>

	</div>

	<button class="btn btn-primary">Mark Attendance</button>

</form>
<table class="table">

	<tr>
		<th>ID</th>
		<th>User</th>
		<th>Project</th>
		<th>Date</th>
		<th>Status</th>
	</tr>

	<%
	for (AttendanceModel a : list) {
	%>

	<tr>
		<td><%=a.getAttendanceId()%></td>
		<td><%=a.getUserId()%></td>
		<td><%=a.getProjectId()%></td>
		<td><%=a.getAttendanceDate()%></td>
		<td><%=a.getStatus()%></td>
	</tr>

	<%
	}
	%>

</table>