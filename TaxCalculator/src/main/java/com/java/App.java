package com.java;

import java.util.Scanner;

import com.java.enumeration.YesNo;
import com.java.pojo.PropertyTax;
import com.java.pojo.TotalTax;
import com.java.pojo.VehicleTax;

/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
    	Scanner sc = new Scanner(System.in);
    	
    	
    	PropertyTax propertyTax = new PropertyTax();
    	VehicleTax vehicleTax = new VehicleTax();
    	TotalTax totalTax = new TotalTax();
    	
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
					propertyTax.calculate();
					break;
				case 2:
					vehicleTax.calculate();
					break;
				case 3:
					totalTax.calculate();
					break;
				case 4:
					System.out.println("Thank you for using");
					return;
				default:
					System.out.println("Wrong choice");
				}
			}
		}
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
//       System.out.println("Enter value for property tax calculation");
//       PropertyTax pro= new PropertyTax();
//       System.out.println("basevalue");
//       double base = scanner.nextDouble();
//       pro.setBasePrice(base);
//       System.out.println("builtup");
//       int builtup = scanner.nextInt();
//       pro.setBuildUpArea(builtup);
//       System.out.println("age");
//       int age = scanner.nextInt();
//       pro.setAge(age);
//       System.out.println("city");
//       YesNo incity =YesNo.valueOf(scanner.next().toUpperCase());
//       pro.setInCity(incity);
//       pro.calculate();
       
//       System.out.println("id: "+pro.getId());
//       System.out.println("Age: "+pro.getAge());
//       System.out.println("BasePrice: "+pro.getBasePrice());
//       System.out.println("builtup: "+pro.getBuildUpArea());
//       System.out.println("city: "+pro.getInCity());
//       System.out.println("tax: "+pro.getPropertyTax());
       
    }
}
