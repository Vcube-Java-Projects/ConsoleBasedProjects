package com.parking.servlet;
import com.parking.dao.BookingDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/bookings")
public class BookingListServlet extends HttpServlet{
    protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws IOException{
        try{
            req.setAttribute("bookings",new BookingDAO().getAll());
            req.getRequestDispatcher("/bookings.jsp").forward(req,resp);
        }catch(Exception e){throw new RuntimeException(e);}
    }
}
