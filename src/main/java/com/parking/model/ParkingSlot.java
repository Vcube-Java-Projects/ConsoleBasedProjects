package com.parking.model;

public class ParkingSlot {
    private int id;
    private String slotNumber, vehicleType, status;
    private double hourly_rate;

    public ParkingSlot() {}

    public ParkingSlot(int id, String slotNumber, String vehicleType,
                       String status, double hourlyRate) {
        this.id = id;
        this.slotNumber = slotNumber;
        this.vehicleType = vehicleType;
        this.status = status;
        this.hourly_rate = hourlyRate;
    }

    public int getId(){return id;}
    public void setId(int id){this.id=id;}
    public String getSlotNumber(){return slotNumber;}
    public void setSlotNumber(String v){slotNumber=v;}
    public String getVehicleType(){return vehicleType;}
    public void setVehicleType(String v){vehicleType=v;}
    public String getStatus(){return status;}
    public void setStatus(String v){status=v;}
    public double getHourlyRate(){return hourly_rate;}
    public void setHourlyRate(double v){hourly_rate=v;}
}
