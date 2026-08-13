package com.parking.servlet;
import com.parking.dao.SlotDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/slots")
public class SlotServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws IOException{
        try{
            req.setAttribute("slots",new SlotDAO().getAll());
            req.getRequestDispatcher("/slots.jsp").forward(req,resp);
        }catch(Exception e){throw new RuntimeException(e);}
    }
}
