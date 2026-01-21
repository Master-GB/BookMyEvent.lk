package Event_Manage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CustomerDBUtil {
	
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// Create the event
	public static boolean insertEventData(String eventTitle,String eventType,String bookingDate,String eventDuration,String attendance_Count,String eventLocation,String budgetRange,String eventDescription) {
		
		int convertAtendance = Integer.parseInt(attendance_Count);
		double convertBudget = Double.parseDouble(budgetRange);
		boolean isSuccess = false;
			
		try {
			con = ConnectDB.getConnection();
			stmt = con.createStatement();
			
			String sql = "INSERT INTO eventdb.eventinfo (eventTitle,eventType,bookingDate,eventDuration,attendanceCount,location,budgetRange,eventDescription) VALUES ('"+eventTitle+"','"+eventType+"','"+bookingDate+"','"+eventDuration+"','"+convertAtendance+"','"+eventLocation+"','"+convertBudget+"','"+eventDescription+"')";
			int check = stmt.executeUpdate(sql);
			
			if(check == 1) {
				isSuccess = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		finally {
			try {
				if (stmt != null) stmt.close();
				if (con != null) con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		
		return isSuccess;
	}
	
	
	public static List<Event> getEventDetails(){
		
		ArrayList<Event>  event = new ArrayList<>();
		
		try {
			
			con = ConnectDB.getConnection();
			stmt = con.createStatement();
			
			String sql = "SELECT * FROM eventdb.eventinfo";
			rs = stmt.executeQuery(sql);
			
			while(rs.next())
			{
				int eventID = rs.getInt(1);
				String eventTitle = rs.getString(2);
				String eventType = rs.getString(3);
				String bookingDate = rs.getString(4);
				String eventDuration = rs.getString(5);
				int attendanceCount =  rs.getInt(6);
				String location = rs.getString(7);
				float budgetRange = rs.getFloat(8);
				String eventDescription = rs.getString(9);
				String eventStatus = rs.getString(10);
			
				Event e1 = new Event(eventID,eventTitle,eventType,bookingDate,eventDuration,attendanceCount,location,budgetRange,eventDescription,eventStatus);
				event.add(e1);
				
			}
		}
		catch(Exception e) 
		{
			e.printStackTrace();
		}
		
		
		return event;
		
	}

	// Delete Event Details
	public static boolean deleteEventDetails(String eventID) {
		
		int parseID = Integer.parseInt(eventID);
		boolean isSuccess = false;
		
		try {
			con = ConnectDB.getConnection();
			stmt = con.createStatement();
			
			String sql = "DELETE FROM eventdb.eventinfo WHERE eventID = '"+parseID+"'";
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;
			}

				
		}
		catch(Exception e) {
			e.printStackTrace();
		}
				
		return isSuccess;
	}

	//Update Event Details
	public static boolean updateEventDetails(String eventID,String eventTitle,String eventType,String bookingDate,String eventDuration,String attendance_Count,String eventLocation,String budgetRange,String eventDescription) {
		
		int parseID = Integer.parseInt(eventID);		
		int parseAttendanceCount = Integer.parseInt(attendance_Count);
		double parseBudget = Double.parseDouble(budgetRange);
		
		boolean isSuccess = false;
		
		try {
			con = ConnectDB.getConnection();
			stmt = con.createStatement();
			
			String sql = "UPDATE eventdb.eventinfo SET eventTitle = '"+eventTitle+"', eventType='"+eventType+"', bookingDate='"+bookingDate+"',eventDuration='"+eventDuration+"',attendanceCount='"+parseAttendanceCount+"',"
					+ "location='"+eventLocation+"',budgetRange='"+parseBudget+"', eventDescription = '"+eventDescription+"'WHERE eventID = '"+parseID+"'";
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;
			}
				
		}
		catch(Exception e) {
			e.printStackTrace();
		}
					
		return isSuccess;
		
	}

   // SearchEvent
	public static List<Event> searchEvent(String eventtitle){
		
		ArrayList<Event>  searchEvent = new ArrayList<>();
		
try {
			
			con = ConnectDB.getConnection();
			stmt = con.createStatement();
			
			String sql = "SELECT * FROM eventdb.eventinfo WHERE eventTitle = '"+eventtitle+"' ";
			rs = stmt.executeQuery(sql);
			
			while(rs.next())
			{
				int eventID = rs.getInt(1);
				String eventTitle = rs.getString(2);
				String eventType = rs.getString(3);
				String bookingDate = rs.getString(4);
				String eventDuration = rs.getString(5);
				int attendanceCount =  rs.getInt(6);
				String location = rs.getString(7);
				float budgetRange = rs.getFloat(8);
				String eventDescription = rs.getString(9);
				String eventStatus = rs.getString(10);
			
				Event e1 = new Event(eventID,eventTitle,eventType,bookingDate,eventDuration,attendanceCount,location,budgetRange,eventDescription,eventStatus);
				searchEvent.add(e1);
				
			}
		}
		catch(Exception e) 
		{
			e.printStackTrace();
		}
		
		
		return searchEvent;
		
	}
}
