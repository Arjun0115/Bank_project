package bank_project;


import java.sql.Connection;
import java.sql.DriverManager;

class database_class {
	public static final String url = "jdbc:mysql://localhost:3306/bank_project" ;
	public static final String name = "root" ;
	public static final String password = "k664fepx@123" ;
		
	public  Connection connect_database(){  
	Connection conn = null ;
		   try{
		       Class.forName("com.mysql.cj.jdbc.Driver") ;
		       conn = DriverManager.getConnection( url , name , password);
		       return conn ;
		   }
		   catch( Exception e){
		       System.out.println(e.getMessage());
		   }
		   return null ;
	}

}