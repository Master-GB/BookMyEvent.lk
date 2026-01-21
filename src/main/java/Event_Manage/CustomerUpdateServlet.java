package Event_Manage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CustomerUpdateServlet")
public class CustomerUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String eventID =request.getParameter("eventID");
		String eventTitle =request.getParameter("eventTitle");
		String eventType =request.getParameter("eventType");
		String bookingDate =request.getParameter("bookingDate");
		String eventDuration =request.getParameter("eventDuration");
		String attendance_Count =request.getParameter("attendanceCount");
		String eventLocation =request.getParameter("eventLocation");
		String budgetRange =request.getParameter("budgetRange");
		String eventDescription =request.getParameter("eventDescription");
		
		boolean isTrue = CustomerDBUtil.updateEventDetails(eventID, eventTitle, eventType, bookingDate, eventDuration, attendance_Count, eventLocation, budgetRange, eventDescription);
	
		List<Event> ev = CustomerDBUtil.getEventDetails();
		request.setAttribute("eventDetails", ev);
		
		if(isTrue == true) {
			request.setAttribute("successMessage", "Data Updated successfully.");	
			
		}
		else {
			request.setAttribute("errorMessage", "Data Is Not Updated.");
		}
		
		RequestDispatcher dis = request.getRequestDispatcher("GetEventDetails.jsp");
		dis.forward(request, response);	
			
	}

}
