package Event_Manage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CustomerDeleteServlet")
public class CustomerDeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
		String eventID =request.getParameter("eventID");
		
		boolean isTrue =CustomerDBUtil.deleteEventDetails(eventID);
		
		List<Event> ev = CustomerDBUtil.getEventDetails();
		request.setAttribute("eventDetails", ev);
		
		if(isTrue == true) {
			request.setAttribute("successMessage", "Data deleted successfully.");		
		}
		else {
			request.setAttribute("errorMessage", "Data is not deleted.");
		}
		
		RequestDispatcher dis = request.getRequestDispatcher("GetEventDetails.jsp");
		dis.forward(request, response);	
		
	}

}
