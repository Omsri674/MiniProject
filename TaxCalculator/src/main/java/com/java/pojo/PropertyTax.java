package com.java.pojo;

import com.java.calculator.Calculator;
import com.java.enumeration.YesNo;

import com.java.supplier.IdGenerator;

public class PropertyTax implements Calculator {
	private int id ; 
	private int buildUpArea;
	private double basePrice;
	private int age;
	private YesNo inCity;
	private double propertyTax;
	
	
	public int getId() {
		return id;
	}
	
	public int getBuildUpArea() {
		return buildUpArea;
	}
	public void setBuildUpArea(int buildUpArea) {
		this.id = IdGenerator.SupplyId.get();
		this.buildUpArea = buildUpArea;
	}
	public double getBasePrice() {
		return basePrice;
	}
	public void setBasePrice(double basePrice) {
		this.basePrice = basePrice;
	}
	public int getAge() {
		return age;
	}
	public void setAge(int age) {
		this.age = age;
	}
	public YesNo getInCity() {
		return inCity;
	}
	public void setInCity(YesNo inCity) {
		this.inCity = inCity;
	}
	public double getPropertyTax() {
		return propertyTax;
	}
	private void setPropertyTax() {
		this.calculate();
		
	}
	
	@Override
	public void calculate() {
		
				
		if(inCity == YesNo.Y) {
			this.propertyTax = 
					(this.buildUpArea * this.age * this.basePrice)+ (0.5 * this.buildUpArea);
			
		}else {
			this.propertyTax = 
					this.buildUpArea * this.age * this.basePrice;
		}
				
	}
	
	
	

}

