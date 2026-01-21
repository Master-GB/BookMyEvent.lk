<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Request Event</title>
    <link href="css/DashBoard.css" rel="stylesheet" type="text/css"/>
    <style>
    
    	header h1{
    	
    		font-size:50px;
    	}
    
        .container {
            padding: 50px 20px; 
            background-size: cover;
            background-position: center;
            min-height: calc(100vh - 160px); 
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.8);
            animation: slideShow 15s infinite;
        }

        @keyframes slideShow {
            0% {background-image: url('images/CustomerCreate/Cbck1.jpg');}
            33% {background-image: url('images/CustomerCreate/Cbck2.jpg');}
            66% {background-image: url('images/CustomerCreate/Cbck3.png');}
            100% {background-image: url('images/CustomerCreate/Cbck4.jpg');}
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
            transition: transform 0.3s ease, background 0.3s ease; 
        }

        button:hover {
            background-color: #218838;
            transform: scale(1.05); 
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
        }

        footer a {
            color: #007BFF;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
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
            const eventTitle = document.getElementById('eventTitle').value.trim();
            const bookingDate = document.getElementById('bookingDate').value;
            const attendanceCount = document.getElementById('attendanceCount').value;
            const budgetRange = document.getElementById('budgetRange').value.trim();

            if (eventTitle === "") {
                alert("Please enter an event title.");
                return false;
            }

            const currentDate = new Date().toISOString().split('T')[0]; 
            if (bookingDate === "") {
                alert("Please select a booking date.");
                return false;
            } else if (bookingDate < currentDate) {
                alert("The booking date cannot be in the past.");
                return false;
            }

            if (attendanceCount === "" || isNaN(attendanceCount) || attendanceCount <= 0) {
                alert("Please enter a valid attendance count.");
                return false;
            }

            if (budgetRange === "" || isNaN(budgetRange.replace(/,/g, ''))) {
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

    <div class="container">
        <h2 style="text-align: center; margin-bottom: 30px; color: black;">Event Booking Form</h2>
        <form method="POST" action="CustomerCreateServlet" onsubmit="return validateForm()"> 
        <div class="form-container">
            <div class="form-column">
                <label for="eventTitle">Event Title</label>
                <input type="text" id="eventTitle" name="eventTitle" placeholder="Enter Event Title" required>

                <label for="eventType">Event Type</label>
                <select id="eventType" name="eventType">
                    <option value="Birthday Event">Birthday Event</option>
                    <option value="Wedding Event">Wedding Event</option>
                    <option value="Corporate Event">Corporate Event</option>
                    <option value="Cultural and Arts Event">Cultural and Arts Event</option>
                    <option value="Sports Event">Sports Event</option>
                </select>

                <label for="bookingDate">Booking Date</label>
                <input type="date" id="bookingDate" name="bookingDate" required>

                <label for="eventDuration">Event Duration</label>
                <select id="eventDuration" name="eventDuration" required>
                    <option value="Half-day">Half-day</option>
                    <option value="Full-day">Full-day</option>
                    <option value="Multiple days">Multiple days</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-column">
                <label for="attendanceCount">Attendance Count</label>
                <input type="number" id="attendanceCount" name="attendanceCount" placeholder="Expected Attendance" required min="1">

                <label for="eventLocation">Location</label>
                <select id="eventLocation" name="eventLocation">
                    <option value="Your Place">Your Place</option>
                    <option value="Hotel">Hotel</option>
                    <option value="Outdoor Venue">Outdoor Venue</option>
                    <option value="Conference Center">Conference Center</option>
                    <option value="Other">Other</option>
                </select>

                <label for="budgetRange">Budget Range</label>
                <input type="text" id="budgetRange" name="budgetRange" placeholder="Enter Budget Range(above 20000)" required min="20000">

                <label for="eventDescription">Event Description</label>
                <textarea id="eventDescription" name="eventDescription" placeholder="Describe your event"></textarea>
            </div>
        </div>

        <div class="form-button">
            <button type="submit">Submit Event Request</button>
        </div>
        </form>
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
