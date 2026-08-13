package com.parking.model;

import java.sql.Timestamp;

public class Booking {
    private int id, slotId;
    private String slotNumber, vehicleNumber, vehicleType, customerName, phone, status;
    private Timestamp startTime, endTime, entryTime, exitTime;
    private double amount;

    public int getId(){return id;}
    public void setId(int v){id=v;}
    public int getSlotId(){return slotId;}
    public void setSlotId(int v){slotId=v;}
    public String getSlotNumber(){return slotNumber;}
    public void setSlotNumber(String v){slotNumber=v;}
    public String getVehicleNumber(){return vehicleNumber;}
    public void setVehicleNumber(String v){vehicleNumber=v;}
    public String getVehicleType(){return vehicleType;}
    public void setVehicleType(String v){vehicleType=v;}
    public String getCustomerName(){return customerName;}
    public void setCustomerName(String v){customerName=v;}
    public String getPhone(){return phone;}
    public void setPhone(String v){phone=v;}
    public String getStatus(){return status;}
    public void setStatus(String v){status=v;}
    public Timestamp getStartTime(){return startTime;}
    public void setStartTime(Timestamp v){startTime=v;}
    public Timestamp getEndTime(){return endTime;}
    public void setEndTime(Timestamp v){endTime=v;}
    public Timestamp getEntryTime(){return entryTime;}
    public void setEntryTime(Timestamp v){entryTime=v;}
    public Timestamp getExitTime(){return exitTime;}
    public void setExitTime(Timestamp v){exitTime=v;}
    public double getAmount(){return amount;}
    public void setAmount(double v){amount=v;}
}
