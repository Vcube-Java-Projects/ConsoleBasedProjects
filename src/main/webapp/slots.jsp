<%@ page import="java.util.List,com.parking.model.ParkingSlot" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html><head><title>Slots</title><link rel="stylesheet" href="css/style.css"></head>
<body><div class="container"><h1>Parking Slots</h1><div class="grid">
<% for(ParkingSlot s:(List<ParkingSlot>)request.getAttribute("slots")) { %>
<div class="slot <%=s.getStatus().toLowerCase()%>"><h2><%=s.getSlotNumber()%></h2>
<p><%=s.getVehicleType()%></p><p>₹<%=s.getHourlyRate()%>/hour</p><b><%=s.getStatus()%></b></div>
<% } %></div><a class="button" href="index.jsp">Home</a></div></body></html>
