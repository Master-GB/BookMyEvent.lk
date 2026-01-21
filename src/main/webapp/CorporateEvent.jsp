<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Event Details</title>
    <link href="css/DashBoard.css" rel="stylesheet" type="text/css"/>
    <link href="css/GetEventDetails.jsp.css" rel="stylesheet" type="text/css"/>
        
    <style>
    	header h1{  	
    		font-size:50px;
    	}
    	
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: rgb(255, 204, 220);
            margin: 0; 
            overflow-x: hidden; 
        }

        header {
            background-color: #007BFF;
            color: white;
            padding: 15px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 60px; 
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
            height: 40px; 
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
        
        .container {
            display: flex; 
            height: calc(100vh - 100px); 
            
        }

        .sidebar {
            width: 220px; 
            background-color: rgb(92, 92, 61); 
            color: white;
            border-right: 2px solid #0056b3; 
            padding: 20px; 
            overflow-y: auto; 
            transition: height 0.3s ease; 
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
        }

        .sidebar a:hover {
            background-color: #0056b3; 
        }

        .main-content {
            flex-grow: 1; 
            padding: 20px;
            overflow-y: auto; 
            background-image: url("images/dashboard/event3.jpg"); 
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

        .event-section {
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            margin: 30px auto;
            max-width: 800px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            position: relative; 
        }

        .event-section h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .event-section p {
            font-size: 16px;
            line-height: 1.6;
            color: #555;
        }

        .event-section ul {
            list-style: none;
            padding: 0;
        }

        .event-section ul li {
            margin: 10px 0;
            padding: 10px;
            background-color: #f9f9f9;
            border-left: 4px solid #007BFF;
        }

        .event-section ul li strong {
            color: #333;
        }

        .decorative-star {
            position: absolute;
            width: 50px;
            height: 50px;
            background-size: cover;
        }

        .star1 {
            top: -10px;
            left: -10px;
        }

        .star2 {
            bottom: -10px;
            right: -10px;
        }

    </style>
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
        <a href="EventPage.jsp">Events</a>
        <a href="CustomerCreate.jsp">Request Events</a>
        <a href="CustomerReadServlet">Your Event</a>
        <a href="AboutUS.jsp">About Us</a>
    </nav>

    <div class="container">
        <div class="sidebar">
            <h3>Event Sections</h3>
            <a href="BirthdayEvent.jsp">Birthday Events</a>
            <a href="WeddingEvent.jsp">Wedding Events</a>
            <a href="CorporateEvent.jsp">Corporate Events</a>
            <a href="CulturalEvent.jsp">Cultural Events</a>
            <a href="SportEvent.jsp">Sports Events</a>
        </div>

        <!-- Main Content Area -->
        <div class="main-content">
           
           <div id="corporate" class="event-section">
		    <h2>Corporate Events</h2>
		    <p>At EventCorp, we understand the importance of a successful corporate event. Whether it's a conference, seminar, or team-building retreat, our expert team is here to ensure everything runs smoothly.</p>
		    
		    <ul>
		        <li><strong>Event Planning:</strong> We provide comprehensive planning services, from venue selection to event logistics, ensuring a seamless experience for you and your guests.</li>
		        <li><strong>Custom Themes:</strong> Our team can create tailored themes to align with your company’s branding and goals, enhancing your event's overall impact.</li>
		        <li><strong>Audio-Visual Solutions:</strong> We offer state-of-the-art audio-visual equipment and support to ensure your presentations and performances are top-notch.</li>
		        <li><strong>Corporate Catering:</strong> Enjoy a wide selection of catering options, from formal dinners to casual buffets, all designed to impress your attendees.</li>
		        <li><strong>Networking Opportunities:</strong> We facilitate networking sessions and activities to help your attendees connect and build valuable relationships.</li>
		        <li><strong>Entertainment:</strong> Our event packages include options for guest speakers, entertainment, and activities that engage and inspire your participants.</li>
		        <li><strong>On-Site Coordination:</strong> Our dedicated event coordinators will be on-site to manage all aspects of your event, allowing you to focus on your guests.</li>
		        <li><strong>Post-Event Evaluation:</strong> We provide feedback and analysis after the event to help you measure success and improve future gatherings.</li>
		    </ul>
		
		    <p>Let us help you create a memorable corporate event that achieves your objectives! Contact us today to start planning your next event.</p>
		    
		    <!-- Decorative elements -->
		    <div class="decorative-star star1"></div>
		    <div class="decorative-star star2"></div>
		</div>
           
            
       </div>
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

    <script>
        // No need for scroll listener to adjust sidebar position
    </script>

</body>
</html>
