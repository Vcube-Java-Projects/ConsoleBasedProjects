package com.parking.dao;

import com.parking.model.ParkingSlot;
import com.parking.util.DBConnection;

import java.sql.*;
import java.util.*;

public class SlotDAO {

    public List<ParkingSlot> getAll() throws Exception {

        List<ParkingSlot> list = new ArrayList<>();

        String sql = "SELECT * FROM parking_slots ORDER BY slot_number";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement p = c.prepareStatement(sql);
             ResultSet r = p.executeQuery()) {

            while (r.next()) {
                list.add(map(r));
            }
        }

        return list;
    }

    public ParkingSlot get(int id) throws Exception {

        String sql = "SELECT * FROM parking_slots WHERE id=?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement p = c.prepareStatement(sql)) {

            p.setInt(1, id);

            try (ResultSet r = p.executeQuery()) {

                if (r.next()) {
                    return map(r);
                }

                return null;
            }
        }
    }

    public void status(int id, String status) throws Exception {

        String sql =
                "UPDATE parking_slots SET status=? WHERE id=?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement p = c.prepareStatement(sql)) {

            p.setString(1, status);
            p.setInt(2, id);

            p.executeUpdate();
        }
    }

    private ParkingSlot map(ResultSet r) throws Exception {

        return new ParkingSlot(
                r.getInt("id"),
                r.getString("slot_number"),
                r.getString("vehicle_type"),
                r.getString("status"),
                r.getDouble("hourly_rate")
        );
    }
}