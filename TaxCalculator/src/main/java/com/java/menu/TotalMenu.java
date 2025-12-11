package com.java.menu;

import com.java.pojo.PropertyTax;
import com.java.pojo.VehicleTax;

public class TotalMenu {
	void total() {
		int totalcount = PropertMenu.propertyList.size() + VehicleMenu.vehicleList.size();
		double totalPropertyTax = PropertMenu.propertyList.stream().mapToDouble(PropertyTax::getPropertyTax).sum();
		double totalVehicleTax = VehicleMenu.vehicleList.stream().mapToDouble(VehicleTax::getVehicleTax).sum();
		
		
	}

}
