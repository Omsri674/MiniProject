package com.java.menu;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

import com.java.calculator.Calculator;
import com.java.calculator.PropertyCalculator;
import com.java.enumeration.YesNo;
import com.java.exception.PropertException;
import com.java.exception.YesNoException;
import com.java.pojo.PropertyTax;

public class PropertMenu {
	static List<PropertyTax> propertyList = new ArrayList();
	Calculator<PropertyTax> proCal = new PropertyCalculator();

	 public void menu() throws YesNoException {
		Scanner sc = new Scanner(System.in);
		
		while(true) {
		System.out.println(" \nEnter your choice:\n 1 Insert \n 2 Calculate property tax \n 3 List all properties \n 4 Exit");
		int ch = sc.nextInt();
		switch(ch) 
		{
			case 1:
			{
				System.out.println("Enter value for property tax calculation\n");
			       PropertyTax pro= new PropertyTax();
			       try {
			       System.out.println("Enter base value of property: ");
			       double base = sc.nextDouble();
			       if(base < 0) {
			    	   throw new PropertException("Enter a valid Base Value..");
			       }
			       pro.setBasePrice(base);
			       System.out.println("Enter built up area of property: ");
			       int builtup = sc.nextInt();
			       if(builtup < 0) {
			    	   throw new PropertException("Enter a valid Built up Value..");
			       }
			       pro.setBuildUpArea(builtup);
			       System.out.println("Enter the age of property: ");
			       int age = sc.nextInt();
			       if(age < 0) {
			    	   throw new PropertException("Enter a valid Age..");
			       }
			       pro.setAge(age);
			       
			       }catch (PropertException e) {
			    	   
			    	   e.printStackTrace();
			    	   return;
			    	   
				}
			       System.out.println("Is the property in the city:");
			       YesNo incity = YesNo.valueOf(YesNo.validate(sc.next()));
			       pro.setInCity(incity);
			       propertyList.add(pro);
			       
			       System.out.println("Property added successfully");
			       break;
			}
			case 2:
			{
				System.out.println("Enter the ID of the property to calculate Tax: ");
				int id = sc.nextInt();
				PropertyTax propertyTax  = 
						propertyList.stream().filter(pro -> pro.getId() == id).findFirst().orElse(null);
				propertyTax.setPropertyTax(proCal.calculate(propertyTax)); 
					System.out.println("Property Tax for "+ id +" is "+propertyTax.getPropertyTax());
					break;
			}
			case 3:
			{
				
				
				System.out.println("=".repeat(150));
				System.out.println(String.format("%20s", "Property Id ") + String.format("%20s", "Base Value ")
				+ String.format("%20s", "Build Up Area ") + String.format("%20s", "Age ")
				+ String.format("%20s", "Is City ") + String.format("%20s", "Property Tax "));
				System.out.println("=".repeat(150));

				propertyList.stream().forEach( pro ->System.out.println(
						String.format("%20s%20s%20s%20s%20s%20s",
					    		pro.getId(),
					    		pro.getBasePrice(),
					    		pro.getBuildUpArea(),
					    		pro.getAge(),
					    		pro.getInCity(),
					    		pro.getPropertyTax())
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
