<%@ page import="java.util.List,com.parking.dao.SlotDAO,com.parking.model.ParkingSlot" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<% List<ParkingSlot> slots=new SlotDAO().getAll(); %>
<!DOCTYPE html><html><head><title>Reserve</title><link rel="stylesheet" href="css/style.css"></head>
<body><div class="container form-container"><h1>Reserve Parking Slot</h1>
<% if(request.getAttribute("error")!=null){ %><div class="error">${error}</div><% } %>
<% if(request.getAttribute("message")!=null){ %><div class="success">${message}</div><% } %>
<form method="post" action="booking">
<label>Slot</label><select name="slotId" required>
<% for(ParkingSlot s:slots) if("AVAILABLE".equals(s.getStatus())){ %>
<option value="<%=s.getId()%>"><%=s.getSlotNumber()%> - <%=s.getVehicleType()%> - ₹<%=s.getHourlyRate()%>/hr</option>
<% } %></select>
<label>Vehicle Type</label><select name="vehicleType"><option>BIKE</option><option>CAR</option><option>SUV</option></select>
<label>Vehicle Number</label><input name="vehicleNumber" required>
<label>Customer Name</label><input name="customerName" required>
<label>Phone</label><input name="phone" required>
<label>Start Time</label><input type="datetime-local" name="startTime" required>
<label>End Time</label><input type="datetime-local" name="endTime" required>
<button type="submit">Reserve</button></form><a class="button" href="index.jsp">Home</a></div></body></html>
