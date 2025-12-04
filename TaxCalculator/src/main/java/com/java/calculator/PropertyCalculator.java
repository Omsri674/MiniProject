package com.java.calculator;

import com.java.enumeration.YesNo;
import com.java.pojo.PropertyTax;

public class PropertyCalculator implements Calculator {
	//PropertyTax propertyTax = new PropertyTax();

	@Override
	public void calculate(PropertyTax propertyTax) {
		double tax;
		if(propertyTax.getInCity() == YesNo.Y) {
			
			
			tax = 	(propertyTax.getBuildUpArea() * propertyTax.getAge() * propertyTax.getBasePrice())+ (0.5 * propertyTax.getBuildUpArea());
			propertyTax.setPropertyTax(tax);
			
		}else {
			tax = propertyTax.getBuildUpArea() * propertyTax.getAge() * propertyTax.getBasePrice()
		}
		
	}

	@Override
	public <T> T calculate(T t) {
		// TODO Auto-generated method stub
		return null;
	}

}
