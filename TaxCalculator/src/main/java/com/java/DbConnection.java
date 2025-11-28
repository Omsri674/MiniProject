package com.java;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbConnection {
	private static final String url = "jdbc:mysql://localhost:3306/projects";
	private static final String user = "root";
	private static final String pwd = "root@39";
	private static final Connection CONNECTION = null;
	
	

	public static Connection getInstance()  {
		if(CONNECTION == null) {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection con = DriverManager.getConnection(url,user,pwd);
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}
		
		return CONNECTION;
		
		
	}
	
	
	//2. create connection object
	
}
