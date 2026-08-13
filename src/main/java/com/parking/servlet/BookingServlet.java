package com.parking.servlet;

import com.parking.dao.*;
import com.parking.model.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws IOException{
        try{
            int slotId=Integer.parseInt(req.getParameter("slotId"));
            SlotDAO sd=new SlotDAO(); ParkingSlot s=sd.get(slotId);
            String type=req.getParameter("vehicleType");

            if(s==null || !"AVAILABLE".equals(s.getStatus())){
                req.setAttribute("error","Slot is not available.");
            }else if(!s.getVehicleType().equals(type)){
                req.setAttribute("error","Vehicle type does not match slot.");
            }else{
                Timestamp start=Timestamp.valueOf(LocalDateTime.parse(req.getParameter("startTime")));
                Timestamp end=Timestamp.valueOf(LocalDateTime.parse(req.getParameter("endTime")));
                if(!end.after(start)) req.setAttribute("error","End time must be after start time.");
                else{
                    BookingDAO bd=new BookingDAO();
                    if(bd.conflict(slotId,start,end)) req.setAttribute("error","Slot already reserved for this time.");
                    else{
                        Booking b=new Booking();
                        b.setSlotId(slotId); b.setVehicleType(type);
                        b.setVehicleNumber(req.getParameter("vehicleNumber"));
                        b.setCustomerName(req.getParameter("customerName"));
                        b.setPhone(req.getParameter("phone"));
                        b.setStartTime(start); b.setEndTime(end);
                        req.setAttribute("message","Booking successful. Booking ID: "+bd.create(b));
                    }
                }
            }
            req.getRequestDispatcher("/booking.jsp").forward(req,resp);
        }catch(Exception e){throw new RuntimeException(e);}
    }
}
