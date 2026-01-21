package Event_Manage;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectDB {

	private static String url = "jdbc:mysql://localhost:3306/eventdb";
	private static String name = "root";
	private static String password = "gihanDB";
	private static Connection con;
	
	public static Connection getConnection() {
		try {
		
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection(url,name,password);
		}
		catch(Exception e) {
				e.printStackTrace();
		}
		
		return con;
	}
	
}