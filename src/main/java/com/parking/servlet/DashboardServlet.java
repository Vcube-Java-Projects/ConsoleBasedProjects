package com.parking.servlet;

import com.parking.dao.BookingDAO;
import com.parking.dao.SlotDAO;
import com.parking.model.Booking;
import com.parking.model.ParkingSlot;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try {

            SlotDAO slotDAO = new SlotDAO();
            BookingDAO bookingDAO = new BookingDAO();

            List<ParkingSlot> slots = slotDAO.getAll();
            List<Booking> bookings = bookingDAO.getAll();

            long total = slots.size();

            long available = slots.stream()
                    .filter(x -> "AVAILABLE".equals(x.getStatus()))
                    .count();

            long occupied = slots.stream()
                    .filter(x -> "OCCUPIED".equals(x.getStatus()))
                    .count();

            long reserved = bookings.stream()
                    .filter(x -> "RESERVED".equals(x.getStatus()))
                    .count();

            long active = bookings.stream()
                    .filter(x -> "ACTIVE".equals(x.getStatus()))
                    .count();

            double revenue = bookings.stream()
                    .filter(x -> "COMPLETED".equals(x.getStatus()))
                    .mapToDouble(x -> x.getAmount())
                    .sum();

            req.setAttribute("total", total);
            req.setAttribute("available", available);
            req.setAttribute("occupied", occupied);
            req.setAttribute("reserved", reserved);
            req.setAttribute("active", active);
            req.setAttribute("revenue", revenue);

            req.getRequestDispatcher("/dashboard.jsp")
                    .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
    }
}