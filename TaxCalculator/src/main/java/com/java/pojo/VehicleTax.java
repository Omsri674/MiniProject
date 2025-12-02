package com.java.pojo;

import com.java.calculator.Calculator;
import com.java.enumeration.*;

public class VehicleTax implements Calculator{
	
	private int registrationNo;
	private String brand;
	private int maxVelocity;
	private int seatsCount;
	private Type vehicleType;
	private double purchaseCost;
	private double vehicleTax;
	public int getRegistrationNo() {
		return registrationNo;
	}
	public void setRegistrationNo(int registrationNo) {
		this.registrationNo = registrationNo;
	}
	public String getBrand() {
		return brand;
	}
	public void setBrand(String brand) {
		this.brand = brand;
	}
	public int getMaxVelocity() {
		return maxVelocity;
	}
	public void setMaxVelocity(int maxVelocity) {
		this.maxVelocity = maxVelocity;
	}
	public int getSeatsCount() {
		return seatsCount;
	}
	public void setSeatsCount(int seatsCount) {
		this.seatsCount = seatsCount;
	}
	public Type getVehicleType() {
		return vehicleType;
	}
	public void setVehicleType(Type vehicleType) {
		this.vehicleType = vehicleType;
	}
	public double getPurchaseCost() {
		return purchaseCost;
	}
	public void setPurchaseCost(double purchaseCost) {
		this.purchaseCost = purchaseCost;
	}
	public double getVehicleTax() {
		return vehicleTax;
	}
	public void setVehicleTax(double vehicleTax) {
		this.vehicleTax = vehicleTax;
	}
	@Override
	public void calculate() {
		switch(this.vehicleType) {
		case PETROL:
			this.vehicleTax = this.maxVelocity + this.seatsCount +(0.10 * this.purchaseCost);
			break;
			
		case DIESEL:
			this.vehicleTax = this.maxVelocity + this.seatsCount +(0.11 * this.purchaseCost);
			break;
			
		case CNGorLPG:
			this.vehicleTax = this.maxVelocity + this.seatsCount +(0.12 * this.purchaseCost);
			break;	
		}
		
	}
	
	
	

}
