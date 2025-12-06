package com.java;

import java.util.Scanner;


import com.java.calculator.VehicleCalculator;
import com.java.exception.YesNoException;
import com.java.menu.PropertMenu;
import com.java.menu.TotalMenu;
import com.java.menu.VehicleMenu;
import com.java.pojo.PropertyTax;
import com.java.pojo.VehicleTax;

/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args ) throws YesNoException
    {
    	Scanner sc = new Scanner(System.in);
    	
    	PropertMenu propertMenu = new PropertMenu();
    	PropertyTax propertyTax = new PropertyTax();
    	VehicleTax vehicleTax = new VehicleTax();
    	TotalMenu totalMenu = new TotalMenu();
    	VehicleMenu vehicleMenu = new VehicleMenu(); 
    	
		System.out.println("=".repeat(30));
		System.out.println("TAXATION BOT");
		System.out.println("=".repeat(30));
		
		System.out.println("LOGIN IN");
		System.out.println("Enter username:");
		String user = sc.next();
		System.out.println("Enter password:");
		String pwd = sc.next();
		boolean isAuth = false;
		switch(user) {
		case "admin":
			if(pwd.equals("admin123"))
				isAuth =true;
		case "owner":
			if(pwd.equals("owner456"))
				isAuth =true;
		case "user":
			if(pwd.equals("user789"))
				isAuth =true;
			
		}
		
		System.out.println("=".repeat(30));


		if (isAuth) {
			while (true) {

				System.out.println("\nEnter your choice : \n1 PROPERTY TAXATION \n2 VEHICLE TAXATION \n3 TOTAL TAXATION \n4 EXIT  ");
				
				int ch = sc.nextInt();
				switch (ch) {
				case 1:
					propertMenu.menu();
					break;
				case 2:
					vehicleMenu.menu();
					break;
				case 3:
					totalMenu.total();
					break;
				case 4:
					System.out.println("Thank you for using");
					return ;
//					System.exit(0);
				default:
					System.out.println("Wrong choice..:(\nMake your choice from 1 to 4...");
				}
			}
		}      
    }
}
