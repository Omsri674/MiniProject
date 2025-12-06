package com.java.menu;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

import com.java.calculator.VehicleCalculator;
import com.java.enumeration.*;
import com.java.enumeration.YesNo;
import com.java.exception.VehicleException;
import com.java.exception.VehicleTypeException;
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
				System.out.println("Enter value for vehicle tax calculation\n");
					VehicleTax veh= new VehicleTax();
			       System.out.println("Enter the Registration Number: ");
			       try {
			       int regNo= sc.nextInt();
			       if(regNo <=0) {
			    	   throw new VehicleException("Enter a valid Registration Number.");
			       }
			       veh.setRegistrationNo(regNo);;
			       
			       System.out.println("Enter Brand of your Vehicle: ");
			       String brand= sc.next();
			       veh.setBrand(brand);;
			       
			       System.out.println("Enter Maximum Velocity of Vehicle: ");
			       int maxVelo = sc.nextInt();
			       if(maxVelo <=0) {
			    	   throw new VehicleException("Enter a valid Maximum Velocity Value.");
			       }
			       veh.setMaxVelocity(maxVelo);;
			       
			       System.out.println("Enter the Capacity: ");
			       int cap = sc.nextInt();
			       if(cap <=0) {
			    	   throw new VehicleException("Enter a valid Seat Capacity Value.");
			       }
			       veh.setSeatsCount(cap);;
			       
			       System.out.println("Enter the Vehicle Type: ");
			       Type type = Type.valueOf(sc.next().toUpperCase());
	    		   veh.setVehicleType(type); ;
			       
			       System.out.println("Enter the Purchase Cost: ");
			       double cost = sc.nextDouble(); 
			       if(cost <=0) {
			    	   throw new VehicleException("Enter a valid Purchase Value.");
			       }
			       veh.setPurchaseCost(cost);
			       }catch (Exception e) {
			    	   
			    	   e.printStackTrace();
			    	   return;
			    	   
				}
			       vehicleCalculator.calculate(veh);
			       vehicleList.add(veh);
			       
			       System.out.println("Vehicle added successfully");
			       break;
			}
			case 2:
			{
				System.out.println("Enter the Registration No. of the vehicle to calculate Tax: ");
				int regNo = sc.nextInt();
				VehicleTax vehicleTax  = 
						vehicleList.stream().filter(veh -> veh.getRegistrationNo() == regNo).findFirst().orElse(null);
				vehicleTax.setVehicleTax(vehicleCalculator.calculate(vehicleTax)); 
				System.out.println("Vehicle Tax for "+ regNo +" is "+vehicleTax.getVehicleTax());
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
			case 4:
				return ;
				
			default:
				System.out.println("Wrong choice..:(\n Make your choice from 1 to 4...");
				

		}
		
		}
	}
}
