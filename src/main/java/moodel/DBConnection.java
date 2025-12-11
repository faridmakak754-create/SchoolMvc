package moodel;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	public static final String URL="jdbc:mysql://localhost:3306/school_mvc";
	public static final String USER ="root";
	public static final String PASS="system";
	
	public static Connection con() {
	Connection conn=null;
	
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn=DriverManager.getConnection(URL, USER, PASS);
		
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}
	
	
	
	return conn;
	
	}
}
