package com.java.calculator;

import com.java.pojo.VehicleTax;


public class VehicleCalculator implements Calculator<VehicleTax> {

	@Override
	public double calculate(VehicleTax t) {
		// TODO Auto-generated method stub
		double tax = 0;
		switch(t.getVehicleType()) 
		{
		
		case PETROL:
			tax= t.getMaxVelocity() + t.getSeatsCount() +(0.10 * t.getPurchaseCost());
			break;
			
		case DIESEL:
			tax= t.getMaxVelocity() + t.getSeatsCount() +(0.11 * t.getPurchaseCost());
			break;
			
		case CNGorLPG:
			tax= t.getMaxVelocity() + t.getSeatsCount() +(0.12 * t.getPurchaseCost());
			break;
				
		}
		return tax;
	}

}
