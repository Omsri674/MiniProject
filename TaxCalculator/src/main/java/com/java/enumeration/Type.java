package com.java.enumeration ;

import com.java.exception.VehicleTypeException;

public enum Type {

	PETROL,
	DIESEL,
	CNGorLPG;
	
	public static Type validate(String type) throws VehicleTypeException{
		
		type = type.toUpperCase();
		
		switch (type) {
		case "PETROL":
			return PETROL;
		
		case "DIESEL":
			return DIESEL;

		case "CNGorLPG":
			return CNGorLPG;
		
		default:
			throw new VehicleTypeException("Vehicle Type be any of them metioned above... Enter a valid one");
		}
	}
}
