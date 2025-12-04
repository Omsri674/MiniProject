package com.java.calculator;

import com.java.enumeration.YesNo;
import com.java.pojo.PropertyTax;

public class PropertyCalculator implements Calculator<PropertyTax> {
	//PropertyTax propertyTax = new PropertyTax();

	@Override
	public double calculate(PropertyTax propertyTax) {
		
		double tax;
		if(propertyTax.getInCity() == YesNo.Y) {
			
			
			tax = 	(propertyTax.getBuildUpArea() * propertyTax.getAge() * propertyTax.getBasePrice())+ (0.5 * propertyTax.getBuildUpArea());
			propertyTax.setPropertyTax(tax);
			
		}else {
			tax = propertyTax.getBuildUpArea() * propertyTax.getAge() * propertyTax.getBasePrice();
		}
		return tax;
	}

	
	

	

}
