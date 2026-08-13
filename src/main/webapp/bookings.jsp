<%@ page import="java.util.List,com.parking.model.Booking" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html><head><title>Bookings</title><link rel="stylesheet" href="css/style.css"></head>
<body><div class="container"><h1>Bookings</h1><table><tr>
<th>ID</th><th>Slot</th><th>Vehicle</th><th>Customer</th><th>Start</th><th>End</th><th>Status</th><th>Amount</th><th>Action</th></tr>
<% for(Booking b:(List<Booking>)request.getAttribute("bookings")){ %>
<tr><td><%=b.getId()%></td><td><%=b.getSlotNumber()%></td><td><%=b.getVehicleNumber()%></td>
<td><%=b.getCustomerName()%></td><td><%=b.getStartTime()%></td><td><%=b.getEndTime()%></td>
<td><%=b.getStatus()%></td><td>₹<%=b.getAmount()%></td><td>
<% if("RESERVED".equals(b.getStatus())){ %><form method="post" action="cancel"><input type="hidden" name="id" value="<%=b.getId()%>"><button class="danger">Cancel</button></form><% } %>
</td></tr><% } %></table><a class="button" href="index.jsp">Home</a></div></body></html>
