package com.java;

import java.sql.Connection;

/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
        Connection connection = new DbConnection().getInstance();
        
        
    }
}
