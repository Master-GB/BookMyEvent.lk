<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Event</title>
    <link href="css/DashBoard.css" rel="stylesheet" type="text/css"/>
    <link href="css/GetEventDetails.jsp.css" rel="stylesheet" type="text/css"/>

    <script type="text/javascript">
        function confirmDelete(eventID) {
            var confirmation = confirm("Are you sure you want to delete this event?");
            if (confirmation) {
                document.getElementById('deleteForm-' + eventID).submit();
            } else {
                return false;
            }
        }

        function showMessage() {
            var successPopup = document.getElementById('successMessagePopup');
            var errorPopup = document.getElementById('errorMessagePopup');            
            if (successPopup) {
                successPopup.style.display = 'block';
                setTimeout(function() {
                    successPopup.style.display = 'none'; 
                }, 3000);
            }
            if (errorPopup) {
                errorPopup.style.display = 'block';
                setTimeout(function() {
                    errorPopup.style.display = 'none'; 
                }, 3000);
            }
        }

        window.onload = function() {
            if (document.getElementById('successMessagePopup') || document.getElementById('errorMessagePopup')) {
                showMessage();
            }
        };

    </script>

    <style>
        header h1 {   	
            font-size:50px;
        }

        .popup-message {
            position: fixed;
            top: 20px;
            left: 50%;
            transform: translateX(-50%);
            padding: 15px 30px;
            border-radius: 5px;
            color: white;
            z-index: 1000;
            font-size: 16px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            opacity: 0.9;
            display: none; 
        }

        .popup-message.success {
            background-color: #28a745; 
        }

        .popup-message.error {
            background-color: #dc3545;
        }

        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-image: url("images/dashboard/DashboardBCK.jpg"); 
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

        .table-container {
            padding: 20px;
            width: 90%;
            max-width: 1400px;
            margin: 20px auto;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.5);
            flex-grow: 1;
        }

        table {
            width: calc(100% - 40px);
            border-collapse: collapse;
            margin: 0 20px;
            font-size: 14px;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }

        th {
            background-color: #007BFF;
            color: white;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:nth-child(odd) {
            background-color: #e9ecef;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .action-buttons {
            display: flex;
            justify-content: flex-start;
            gap: 10px;
        }

        .action-btn {
            padding: 5px 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            display: inline-block;
            text-align: center;
        }

        .delete-btn {
            background-color: #dc3545;
            color: white;
        }

        .update-btn {
            background-color: #28a745;
            color: white;
        }

        .delete-btn:hover {
            background-color: #c82333;
        }

        .update-btn:hover {
            background-color: #218838;
        }

        .search-btn {
            padding: 8px 16px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .search-btn:hover {
            background-color: #0056b3;
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
            margin-top: auto;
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

    <c:if test="${not empty successMessage}">
        <div id="successMessagePopup" class="popup-message success">
            <strong>${successMessage}</strong>
            <c:set var="successMessage" value="" />
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div id="errorMessagePopup" class="popup-message error">
            <strong>${errorMessage}</strong>
            <c:set var="errorMessage" value="" />
        </div>
    </c:if>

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

    <div class="table-container">
        <h1 style="text-align: center; margin-bottom: 30px; color: black;">Event Details</h1>

        <!-- Search Bar -->
        <div style="text-align: center; margin-bottom: 20px;">
            <form method="post" action="SearchServlet">
                <input type="text" name="title" placeholder="Search Events..." style="padding: 8px; width: 250px;">
                <input type="submit" value="Search" class="search-btn">
            </form>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Event ID</th>
                    <th>Event Title</th>
                    <th>Event Type</th>
                    <th>Booking Date</th>
                    <th>Event Duration</th>
                    <th>Attendance Count</th>
                    <th>Location</th>
                    <th>Budget</th>
                    <th>Description</th>
                    <th>Event Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody id="eventTableBody">
                <c:forEach var="event" items="${eventDetails}">
                    <tr>
                        <td>${event.eventID}</td>
                        <td>${event.eventTitle}</td>
                        <td>${event.eventType}</td>
                        <td>${event.bookingDate}</td>
                        <td>${event.eventDuration}</td>
                        <td>${event.attendanceCount}</td>
                        <td>${event.location}</td>
                        <td>${event.budgetRange}</td>
                        <td>${event.eventDescription}</td>
                        <td>${event.eventStatus}</td>
                        <td>
                            <div class="action-buttons">
                                <form id="deleteForm-${event.eventID}" action="CustomerDeleteServlet" method="POST" style="display:inline;">
                                    <input type="hidden" name="eventID" value="${event.eventID}" />
                                    <button type="button" onclick="confirmDelete('${event.eventID}')" class="action-btn delete-btn">Delete</button>
                                </form>
                                <form action="updateEventDetails.jsp" method="POST" style="display:inline;">                               	
                                    <input type="hidden" name="eventID" value="${event.eventID}"/>
                                    <input type ="hidden" name="eventTitle" value ="${event.eventTitle}"/>
                                    <input type ="hidden" name="eventType" value ="${event.eventType}"/>
                                    <input type ="hidden" name="bookingDate" value ="${event.bookingDate}"/>
                                    <input type ="hidden" name="eventDuration" value ="${event.eventDuration}"/>
                                    <input type ="hidden" name="attendanceCount" value ="${event.attendanceCount}"/>
                                    <input type ="hidden" name="location" value ="${event.location}"/>
                                    <input type ="hidden" name="budgetRange" value ="${event.budgetRange}"/>
                                    <input type ="hidden" name="eventDescription" value ="${event.eventDescription}"/>                                   
                                    <button type="submit" class="action-btn update-btn">Update</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <footer>
    <p>&copy; 2024 Taxi Services Helpdesk. All rights reserved.</p>
</footer>

</body>
</html>
