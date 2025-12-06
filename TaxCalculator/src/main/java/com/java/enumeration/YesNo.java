package com.java.enumeration;

import com.java.exception.YesNoException;

public enum YesNo {

	Y,
	N;
	
	public static String validate(String yesNO) throws YesNoException{
		
		yesNO = yesNO.toUpperCase();
		switch(yesNO) {
		case "Y":
			return "Y";
		case "N":
			return "N";
		default:
			throw new YesNoException("Input should be Y or N");
		}
	}
}
