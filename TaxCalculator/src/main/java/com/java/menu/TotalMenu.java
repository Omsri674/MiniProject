package com.java.menu;

import com.java.pojo.PropertyTax;
import com.java.pojo.VehicleTax;

public class TotalMenu {
	public void total() {
		int totalcount = PropertMenu.propertyList.size() + VehicleMenu.vehicleList.size();
		double propertyTotal = PropertMenu.propertyList.stream().mapToDouble(PropertyTax::getPropertyTax).sum();
		double vehicleTotal = VehicleMenu.vehicleList.stream().mapToDouble(VehicleTax::getVehicleTax).sum();
		
		double totalTax = propertyTotal + vehicleTotal;
		System.out.println("=".repeat(100));
		
		System.out.println(
				String.format("%20s", "Particular") + String.format("%30s", "Quantity") + String.format("%30s", "Tax"));

		System.out.println("=".repeat(100));
		System.out
		.println(String.format("%20s", "Property") + String.format("%30s", PropertMenu.propertyList.size()) + String.format("%30s", propertyTotal));
System.out
		.println(String.format("%20s", "Vehicle") + String.format("%30s", VehicleMenu.vehicleList.size()) + String.format("%30s", vehicleTotal));
System.out.println("=".repeat(100));

System.out.println(String.format("%20s", "Total")+String.format("%30s", "---") + String.format("%30s", totalcount));

		
	}

}
