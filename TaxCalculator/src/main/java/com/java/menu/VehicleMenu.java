package com.java.menu;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

import com.java.calculator.VehicleCalculator;
import com.java.enumeration.*;
import com.java.enumeration.YesNo;
import com.java.pojo.PropertyTax;
import com.java.pojo.VehicleTax;

public class VehicleMenu {

	static List<VehicleTax> vehicleList = new ArrayList();
	
	VehicleCalculator vehicleCalculator = new VehicleCalculator();

	 public void menu() {
		Scanner sc = new Scanner(System.in);
		
		while(true) {
		System.out.println(" \nEnter your choice:\n 1 Insert \n 2 Calculate vehicle tax \n 3 List all vehicles \n 4 Exit");
		int ch = sc.nextInt();
		switch(ch) 
		{
			case 1:
			{
				System.out.println("Enter value for vehicle tax calculation");
					VehicleTax veh= new VehicleTax();
			       System.out.println("Enter the Registration Number: ");
			       int regNo= sc.nextInt();
			       veh.setRegistrationNo(regNo);;
			       
			       System.out.println("Enter Brand of your Vehicle: ");
			       String brand= sc.next();
			       veh.setBrand(brand);;
			       
			       System.out.println("Enter Maximum Velocity of Vehicle: ");
			       int maxVelo = sc.nextInt();
			       veh.setMaxVelocity(maxVelo);;
			       
			       System.out.println("Enter the Capacity: ");
			       int cap = sc.nextInt();
			       veh.setSeatsCount(cap);;
			       
			       System.out.println("Enter the Vehicle Type: ");
			       Type type = Type.valueOf(sc.next().toUpperCase());
	    		   veh.setVehicleType(type); ;
			       
			       System.out.println("Enter the Purchase Cost: ");
			       double cost = sc.nextDouble(); 
			       veh.setPurchaseCost(cost);
			       
			       vehicleCalculator.calculate(veh);
			       vehicleList.add(veh);
			       
			       System.out.println("Vehicle added successfully");
			       break;
			}
			case 2:
			{
				System.out.println("Enter the ID of the property to calculate Tax: ");
				int id = sc.nextInt();
//				VehicleTax vehicleTax  = 
//						vehicleList.stream().filter(pro -> pro.getId() == id).findFirst().orElse(null);
//					System.out.println("Property Tax for "+ id +" is "+vehicleTax.);
					break;
			}
			case 3:
			{
				
				
				System.out.println("=".repeat(150));
				System.out.println(
				        String.format("%20s", "Registration No")
				      + String.format("%20s", "Brand")
				      + String.format("%20s", "Max Velocity")
				      + String.format("%20s", "Seats Count")
				      + String.format("%20s", "Vehicle Type")
				      + String.format("%20s", "Purchase Cost")
				      + String.format("%20s", "Vehicle Tax")
				);

				System.out.println("=".repeat(150));

				vehicleList.stream().forEach( veh ->System.out.println(
						String.format("%20s", veh.getRegistrationNo())
			      + String.format("%20s", veh.getBrand())
			      + String.format("%20s", veh.getMaxVelocity())
			      + String.format("%20s", veh.getSeatsCount())
			      + String.format("%20s", veh.getVehicleType())
			      + String.format("%20s", veh.getPurchaseCost())
			      + String.format("%20s", veh.getVehicleTax())
						));
				System.out.println("=".repeat(150));


				break;
			}
		}
		
		}
	}
}
