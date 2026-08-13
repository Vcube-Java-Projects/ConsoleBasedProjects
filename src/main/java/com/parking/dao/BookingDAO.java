package com.parking.dao;

import com.parking.model.Booking;
import com.parking.util.DBConnection;
import java.sql.*;
import java.util.*;

public class BookingDAO {
    public boolean conflict(int slot, Timestamp start, Timestamp end)throws Exception{
        String sql="SELECT COUNT(*) FROM bookings WHERE slot_id=? AND status IN ('RESERVED','ACTIVE') AND start_time < ? AND end_time > ?";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql)){
            p.setInt(1,slot); p.setTimestamp(2,end); p.setTimestamp(3,start);
            try(ResultSet r=p.executeQuery()){r.next(); return r.getInt(1)>0;}
        }
    }

    public int create(Booking b)throws Exception{
        String sql="INSERT INTO bookings(slot_id,vehicle_number,vehicle_type,customer_name,phone,start_time,end_time,status) VALUES(?,?,?,?,?,?,?,'RESERVED')";
        try(Connection c=DBConnection.getConnection();
            PreparedStatement p=c.prepareStatement(sql,Statement.RETURN_GENERATED_KEYS)){
            p.setInt(1,b.getSlotId()); p.setString(2,b.getVehicleNumber());
            p.setString(3,b.getVehicleType()); p.setString(4,b.getCustomerName());
            p.setString(5,b.getPhone()); p.setTimestamp(6,b.getStartTime());
            p.setTimestamp(7,b.getEndTime()); p.executeUpdate();
            try(ResultSet r=p.getGeneratedKeys()){if(r.next())return r.getInt(1);}
        }
        return 0;
    }

    public List<Booking> getAll()throws Exception{
        List<Booking> list=new ArrayList<>();
        String sql="SELECT b.*,s.slot_number FROM bookings b JOIN parking_slots s ON b.slot_id=s.id ORDER BY b.id DESC";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql); ResultSet r=p.executeQuery()){
            while(r.next()){
                Booking b=new Booking();
                b.setId(r.getInt("id")); b.setSlotId(r.getInt("slot_id"));
                b.setSlotNumber(r.getString("slot_number")); b.setVehicleNumber(r.getString("vehicle_number"));
                b.setVehicleType(r.getString("vehicle_type")); b.setCustomerName(r.getString("customer_name"));
                b.setPhone(r.getString("phone")); b.setStartTime(r.getTimestamp("start_time"));
                b.setEndTime(r.getTimestamp("end_time")); b.setEntryTime(r.getTimestamp("entry_time"));
                b.setExitTime(r.getTimestamp("exit_time")); b.setStatus(r.getString("status"));
                b.setAmount(r.getDouble("amount")); list.add(b);
            }
        }
        return list;
    }

    public void cancel(int id)throws Exception{
        try(Connection c=DBConnection.getConnection();
            PreparedStatement p=c.prepareStatement("UPDATE bookings SET status='CANCELLED' WHERE id=? AND status='RESERVED'")){
            p.setInt(1,id); p.executeUpdate();
        }
    }

    public void entry(int id)throws Exception{
        try(Connection c=DBConnection.getConnection();
            PreparedStatement p=c.prepareStatement("UPDATE bookings SET status='ACTIVE',entry_time=NOW() WHERE id=? AND status='RESERVED'")){
            p.setInt(1,id); if(p.executeUpdate()==0)throw new Exception("Invalid reservation");
        }
    }

    public double exit(int id)throws Exception{
        long minutes; double rate;
        String q="SELECT TIMESTAMPDIFF(MINUTE,b.entry_time,NOW()),s.hourly_rate FROM bookings b JOIN parking_slots s ON b.slot_id=s.id WHERE b.id=? AND b.status='ACTIVE'";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(q)){
            p.setInt(1,id); try(ResultSet r=p.executeQuery()){
                if(!r.next())throw new Exception("Active booking not found");
                minutes=r.getLong(1); rate=r.getDouble(2);
            }
        }
        double amount=Math.max(1,Math.ceil(minutes/60.0))*rate;
        try(Connection c=DBConnection.getConnection();
            PreparedStatement p=c.prepareStatement("UPDATE bookings SET status='COMPLETED',exit_time=NOW(),amount=? WHERE id=?")){
            p.setDouble(1,amount); p.setInt(2,id); p.executeUpdate();
        }
        return amount;
    }
}
