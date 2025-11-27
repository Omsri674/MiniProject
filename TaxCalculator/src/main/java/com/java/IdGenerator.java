package com.java;

import java.util.function.Supplier;

public class IdGenerator {
	
	public static int counter = 0;
	
	public static final Supplier<Integer>  SupplyId = ()-> ++counter;

}
