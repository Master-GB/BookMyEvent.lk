package Event_Manage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
		
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			String title = request.getParameter("title");
			try {
				
				List<Event> ev = CustomerDBUtil.searchEvent(title);
				request.setAttribute("eventDetails", ev);						
			}
			catch(Exception e)
			{
				e.printStackTrace();
			}
			
			RequestDispatcher dis = request.getRequestDispatcher("GetEventDetails.jsp");
			dis.forward(request, response);
		}
		
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
			doGet(request, response);
		}
		
	

}
