package com.parking.servlet;
import com.parking.dao.BookingDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/entry")
public class EntryServlet extends HttpServlet{
    protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws IOException{
        try{
            new BookingDAO().entry(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect("bookings");
        }catch(Exception e){throw new RuntimeException(e);}
    }
}
