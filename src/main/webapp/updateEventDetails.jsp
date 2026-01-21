<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Event Details</title>
    <link href="css/DashBoard.css" rel="stylesheet" type="text/css"/>
    <style>
    	header h1{  	
    		font-size:50px;
    	}
    
        body {
	        font-family: 'Poppins', sans-serif;
	        background: linear-gradient(135deg, #a1c4fd, #c2e9fb);
	        background-size: cover;
	        background-position: center;
	        color: #333;
	        line-height: 1.6;
	        font-size: 16px;
	        min-height: 100vh;
    	}
        .container {
            padding: 50px 20px;
            background-size: cover;
            background-position: center;
            min-height: calc(100vh - 160px);
            color: dark;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.8);
            animation: slideShow 15s infinite;
        }

        header {
            background-color: #007BFF;
            color: white;
            padding: 15px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .header-left img {
            width: 100px;
            height: auto;
        }

        .header-center h1 {
            margin: 0;
        }

        .header-right a {
            margin-left: 15px;
            padding: 8px 16px;
            background-color: #ff4d4d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .header-right a:hover {
            background-color: #ff3333;
        }

        nav {
            background-color: #333;
            padding: 10px;
            text-align: center;
        }

        nav a {
            margin: 0 15px;
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        nav a:hover {
            color: #ddd;
        }

        .form-container {
            display: flex;
            justify-content: space-between;
            background-color: rgba(0, 123, 255, 0.3);
            padding: 40px;
            border-radius: 15px;
            max-width: 1000px;
            margin: 0 auto 40px auto;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.6);
        }

        .form-column {
            width: 48%;
        }

        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: #333;
            font-size: 16px;
        }

        input[type="text"], input[type="number"], select, textarea, input[type="date"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 25px;
            border-radius: 10px;
            border: 2px solid #ccc;
            background-color: #f9f9f9;
            font-size: 15px;
        }
        
        input[type="text"]:focus, input[type="number"]:focus, select:focus, textarea:focus, input[type="date"]:focus {
            border-color: #007BFF;
            box-shadow: 0 0 8px rgba(0, 123, 255, 0.3);
            outline: none;
        }

        textarea {
            height: 120px;
            resize: vertical;
        }

        .form-button {
            text-align: center;
            margin-top: 20px;
        }

        button {
            background: linear-gradient(135deg, #28a745, #218838);
            color: white;
            padding: 14px 35px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-size: 18px;
        }

        button:hover {
            background-color: #218838;
            box-shadow: 0 12px 35px rgba(0, 123, 255, 0.3);
            transform: translateY(-3px);
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
        }

        footer a {
            color: #bbb;
            text-decoration: none;
        }

        footer a:hover {
            color: white;
        }

        .social-media img {
            width: 30px;
            height: 30px;
            margin: 0 10px;
            vertical-align: middle;
        }
    </style>

    <script>
        function validateForm() {
            const eventTitle = document.getElementById("eventTitle").value.trim();
            const eventType = document.getElementById("eventType").value;
            const bookingDate = document.getElementById("bookingDate").value;
            const attendanceCount = document.getElementById("attendanceCount").value;
            const budgetRange = document.getElementById("budgetRange").value.trim();
            
            if (eventTitle === "") {
                alert("Event Title cannot be empty.");
                return false;
            }

            if (eventType === "") {
                alert("Please select an Event Type.");
                return false;
            }

            const today = new Date().toISOString().split('T')[0];
            if (bookingDate === "") {
                alert("Please select a Booking Date.");
                return false;
            } else if (bookingDate < today) {
                alert("Booking Date cannot be in the past.");
                return false;
            }

            if (attendanceCount === "" || isNaN(attendanceCount) || attendanceCount <= 0) {
                alert("Please enter a valid number for Attendance Count.");
                return false;
            }

            if (budgetRange === "" || isNaN(budgetRange) || budgetRange <= 0) {
                alert("Please enter a valid budget range.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>

    <header>
        <div class="header-left">
            <img src="images/logo.png" alt="Company Logo">
        </div>
        <div class="header-center">
            <h1>BookMyEvent.lk</h1>
            <p>Welcome</p>
        </div>
        <div class="header-right">
            <a href="CustomerCreate.jsp">Request Event</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </header>

    <nav>
        <a href="DashBoard.jsp">Home</a>
        <a href="BirthdayEvent.jsp">Events</a>
        <a href="CustomerCreate.jsp">Request Events</a>
        <a href="CustomerReadServlet">Your Event</a>
        <a href="AboutUS.jsp">About Us</a>
    </nav>

    <%
        String eventID = request.getParameter("eventID");
        String eventTitle = request.getParameter("eventTitle");
        String eventType = request.getParameter("eventType");
        String bookingDate = request.getParameter("bookingDate");
        String eventDuration = request.getParameter("eventDuration");
        String attendanceCount = request.getParameter("attendanceCount");
        String eventLocation = request.getParameter("eventLocation");
        String budgetRange = request.getParameter("budgetRange");
        String eventDescription = request.getParameter("eventDescription");
    %>

    <div class="container">
        <h2 style="text-align: center; margin-bottom: 30px; color: black;">Update Event Details</h2>
        <form method="POST" action="CustomerUpdateServlet" onsubmit="return validateForm()">
            <div class="form-container">
                <div class="form-column">
                    <input type="hidden" name="eventID" value="<%= eventID %>">

                    <label for="eventTitle">Event Title</label>
                    <input type="text" id="eventTitle" name="eventTitle" value="<%= eventTitle %>">

                    <label for="eventType">Event Type</label>
                    <select id="eventType" name="eventType">
                        <option value="Birthday Event" <%= eventType != null && eventType.equals("Birthday Event") ? "selected" : "" %>>Birthday Event</option>
                        <option value="Wedding Event" <%= eventType != null && eventType.equals("Wedding Event") ? "selected" : "" %>>Wedding Event</option>
                        <option value="Corporate Event" <%= eventType != null && eventType.equals("Corporate Event") ? "selected" : "" %>>Corporate Event</option>
                        <option value="Cultural and Arts Event" <%= eventType != null && eventType.equals("Cultural and Arts Event") ? "selected" : "" %>>Cultural and Arts Event</option>
                        <option value="Sports Event" <%= eventType != null && eventType.equals("Sports Event") ? "selected" : "" %>>Sports Event</option>
                    </select>

                    <label for="bookingDate">Booking Date</label>
                    <input type="date" id="bookingDate" name="bookingDate" value="<%= bookingDate %>">

                    <label for="eventDuration">Event Duration</label>
                    <select id="eventDuration" name="eventDuration">
                        <option value="Half-day" <%= eventDuration != null && eventDuration.equals("Half-day") ? "selected" : "" %>>Half-day</option>
                        <option value="Full-day" <%= eventDuration != null && eventDuration.equals("Full-day") ? "selected" : "" %>>Full-day</option>
                        <option value="Multiple days" <%= eventDuration != null && eventDuration.equals("Multiple days") ? "selected" : "" %>>Multiple days</option>
                        <option value="Other" <%= eventDuration != null && eventDuration.equals("Other") ? "selected" : "" %>>Other</option>
                    </select>
                </div>

                <div class="form-column">
                    <label for="attendanceCount">Attendance Count</label>
                    <input type="number" id="attendanceCount" name="attendanceCount" value="<%= attendanceCount %>">

                    <label for="eventLocation">Location</label>
                    <select id="eventLocation" name="eventLocation">
                        <option value="Your Place" <%= eventLocation != null && eventLocation.equals("Your Place") ? "selected" : "" %>>Your Place</option>
                        <option value="Hotel" <%= eventLocation != null && eventLocation.equals("Hotel") ? "selected" : "" %>>Hotel</option>
                        <option value="Outdoor Venue" <%= eventLocation != null && eventLocation.equals("Outdoor Venue") ? "selected" : "" %>>Outdoor Venue</option>
                        <option value="Conference Center" <%= eventLocation != null && eventLocation.equals("Conference Center") ? "selected" : "" %>>Conference Center</option>
                        <option value="Other" <%= eventLocation != null && eventLocation.equals("Other") ? "selected" : "" %>>Other</option>
                    </select>

                    <label for="budgetRange">Budget Range</label>
                    <input type="text" id="budgetRange" name="budgetRange" value="<%= budgetRange %>" min="20000">

                    <label for="eventDescription">Event Description</label>
                    <textarea id="eventDescription" name="eventDescription"><%= eventDescription != null ? eventDescription : "" %></textarea>
                </div>
            </div>

            <div class="form-button">
                <button type="submit">Update Event Request</button>
            </div>
        </form>
    </div>

    <footer>
        <p>&copy; 2024 EventCorp. All rights reserved.</p>
        <div class="social-media">
            <a href="#"><img src="images/facebook.png" alt="Facebook"></a>
            <a href="#"><img src="images/twitter.png" alt="Twitter"></a>
            <a href="#"><img src="images/linkedin.png" alt="LinkedIn"></a>
        </div>
    </footer>

</body>
</html>
