package com.java.menu;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

import com.java.enumeration.YesNo;
import com.java.pojo.PropertyTax;

public class PropertMenu {
	static List<PropertyTax> propertyList = new ArrayList();

	void menu() {
		Scanner sc = new Scanner(System.in);
		
		while(true) {
		System.out.println(" \nEnter your choice:\n 1 Insert \n 2 Calculate property tax \n 3 List all properties \n 4 Exit");
		int ch = sc.nextInt();
		switch(ch) 
		{
			case 1:
			{
				System.out.println("Enter value for property tax calculation");
			       PropertyTax pro= new PropertyTax();
			       System.out.println("Enter base value of property: ");
			       double base = sc.nextDouble();
			       pro.setBasePrice(base);
			       System.out.println("Enter built up area of property: ");
			       int builtup = sc.nextInt();
			       pro.setBuildUpArea(builtup);
			       System.out.println("Enter the age of property: ");
			       int age = sc.nextInt();
			       pro.setAge(age);
			       System.out.println("Is the property in the city:");
			       YesNo incity =YesNo.valueOf(sc.next().toUpperCase());
			       pro.setInCity(incity);
			       pro.calculate();
			       propertyList.add(pro);
			       
			       System.out.println("Property added successfully");
			}
			case 2:
			{
				System.out.println("Enter the ID of the property to calculate Tax: ");
				int id = sc.nextInt();
				PropertyTax propertyTax  = 
						propertyList.stream().filter(pro -> pro.getId() == id).findFirst().orElse(null);
					System.out.println("Property Tax for "+ id +" is "+propertyTax.getPropertyTax());
				
			}
			case 3:
			{
				
				
				System.out.println("=".repeat(20));
				System.out.println(String.format("%10s", "Property Id") + String.format("%10s", "Base Value")
				+ String.format("%10s", "Build Up Area") + String.format("%10s", "Age")
				+ String.format("%10s", "Is City?") + String.format("%10s", "Property Tax"));
				
				propertyList.stream().forEach( pro ->System.out.println(
						String.format("%20s%20s%20s%20s%20s%20s",
					    		pro.getId(),
					    		pro.getBasePrice(),
					    		pro.getBuildUpArea(),
					    		pro.getAge(),
					    		pro.getInCity(),
					    		pro.getPropertyTax())
						));

					
			}
		}
		
		}
	}
}
