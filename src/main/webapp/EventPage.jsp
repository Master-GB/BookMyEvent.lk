<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Event Details</title>
    <link href="css/DashBoard.css" rel="stylesheet" type="text/css"/>
    <link href="css/GetEventDetails.jsp.css" rel="stylesheet" type="text/css"/>
        
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: rgb(255, 204, 220);
            margin: 0; 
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
            margin: 0; 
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

        .sidebar {
		    width: 220px; /* Set width for sidebar */
		    position: fixed; /* Keep sidebar fixed */
		    left: 0;
		    top: 142px; /* Position below the header */
		    padding: 20px;
		    background-color: rgb(92, 92, 61); 
		    color: white; /* Text color for sidebar */
		    border-right: 2px solid #0056b3; /* Define border */
		    height: calc(100vh - 100px); /* Full height minus header */
		    overflow-y: auto; /* Scroll if content exceeds height */
		    margin: 0; /* Ensure no margin affecting the height */
		}

        .sidebar h3 {
            margin: 0;
            font-size: 24px; 
            text-align: center;
            color: white; 
            border-bottom: 2px solid #0056b3; 
            padding-bottom: 10px; 
        }

        .sidebar a {
            display: block;
            margin: 15px 0; 
            padding: 10px; 
            color: white; 
            text-decoration: none;
            font-weight: bold;
            border-radius: 5px; 
            transition: background-color 0.3s; 

        .sidebar a:hover {
            background-color: #0056b3; 
        }

        .main-content {
            margin-left: 240px; 
            padding: 20px;
            flex-grow: 1; 
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
            margin: 0;
        }

        footer a {
            color: #007BFF;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
        }

        footer p {
            margin: 5px 0;
        }

        .social-media img {
            width: 30px;
            height: 30px;
            margin: 0 10px;
            vertical-align: middle;
        }
    </style>
</head>
<body>

    <header>
        <div class="header-left">
            <img src="images/dashboard/logo.png" alt="Company Logo">
        </div>
        <div class="header-center">
            <h1>EventCorp</h1>
            <p>Welcome, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Guest" %>!</p>
        </div>
        <div class="header-right">
            <a href="CustomerCreate.jsp">Request Event</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </header>

    <nav>
        <a href="DashBoard.jsp">Home</a>
        <a href="EventPage.jsp">Events</a>
        <a href="CustomerCreate.jsp">Request Events</a>
        <a href="CustomerReadServlet">Your Event</a>
        <a href="AboutUS.jsp">About Us</a>
    </nav>

    <div class="sidebar">
        <h3>Event Sections</h3>
        <a href="BirthdayEvent.jsp">Birthday Events</a>
        <a href="#wedding">Wedding Events</a>
        <a href="#corporate">Corporate Events</a>
        <a href="#cultural">Cultural Events</a>
        <a href="#sports">Sports Events</a>
    </div>

   
    <div class="main-content">
        
    </div>

    <footer>
        <p>&copy; 2024 EventCorp. All Rights Reserved.</p>
        <p><a href="privacy-policy.jsp">Privacy Policy</a> | <a href="terms-of-service.jsp">Terms of Service</a></p>
        <p>Contact Us: <br>
            Email: <a href="mailto:info@eventcorp.com">info@eventcorp.com</a> | 
            Phone: +9477 212 9380 | 
            Location: 100 Main Street, 11, Colombo, Sri Lanka
        </p>
        <div class="social-media">
            <a href="https://facebook.com" target="_blank"><img src="images/dashboard/facebook-logo.png" alt="Facebook"></a>
            <a href="https://twitter.com" target="_blank"><img src="images/dashboard/twitter-icon.webp" alt="Twitter"></a>
            <a href="https://instagram.com" target="_blank"><img src="images/dashboard/nstagram-logo1-.webp" alt="Instagram"></a>
        </div>
    </footer>

</body>
</html>
