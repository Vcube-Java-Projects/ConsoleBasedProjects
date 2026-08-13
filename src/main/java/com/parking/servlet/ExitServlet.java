package com.parking.servlet;
import com.parking.dao.BookingDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/exit")
public class ExitServlet extends HttpServlet{
    protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws IOException{
        try{
            double amount=new BookingDAO().exit(Integer.parseInt(req.getParameter("id")));
            req.setAttribute("amount",amount);
            req.getRequestDispatcher("/receipt.jsp").forward(req,resp);
        }catch(Exception e){throw new RuntimeException(e);}
    }
}
