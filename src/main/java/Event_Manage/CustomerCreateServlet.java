package Event_Manage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/CustomerCreateServlet")
public class CustomerCreateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String eventTitle =request.getParameter("eventTitle");
		String eventType =request.getParameter("eventType");
		String bookingDate =request.getParameter("bookingDate");
		String eventDuration =request.getParameter("eventDuration");
		String Attendance_Count =request.getParameter("attendanceCount");
		String eventLocation =request.getParameter("eventLocation");
		String budgetRange =request.getParameter("budgetRange");
		String eventDescription =request.getParameter("eventDescription");
		
		Boolean isTrue = CustomerDBUtil.insertEventData(eventTitle, eventType, bookingDate, eventDuration, Attendance_Count, eventLocation, budgetRange, eventDescription);
		
		if(isTrue == true) {
			try {
			List<Event> ev = CustomerDBUtil.getEventDetails();
			request.setAttribute("eventDetails", ev);		
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			
			RequestDispatcher dis = request.getRequestDispatcher("GetEventDetails.jsp");
			dis.forward(request, response);
		}
		else {
			
			RequestDispatcher dis = request.getRequestDispatcher("CustomerCreate.jsp");
	 	    dis.forward(request, response);
		}
		
		 
		
		
	}

}
