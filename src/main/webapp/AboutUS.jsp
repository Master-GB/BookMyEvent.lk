<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - EventCorp</title>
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
            padding: 0; 
            font-family: Arial, sans-serif;
        }

        header, footer, nav {
            width: 100%;
            box-sizing: border-box;
        }

        header {
            background-color: #007BFF;
            color: white;
            padding: 15px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-sizing: border-box;
        }

        .header-left img {
            width: 100px;
            height: auto;
        }

        .header-center h1 {
            margin: 0;
            font-size: 1.8em;
        }

        .header-center p {
            margin: 0;
            font-size: 1em;
        }

        .header-right a {
            margin-left: 15px;
            padding: 8px 16px;
            background-color: #ff4d4d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        .header-right a:hover {
            background-color: #ff3333;
        }

        nav {
            background-color: #333;
            padding: 10px 0;
            text-align: center;
        }

        nav a {
            margin: 0 15px;
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        nav a:hover {
            color: #ddd;
        }

        .content {
            max-width: 900px; 
            margin: 30px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px; 
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            flex-grow: 1;
        }

        .content h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
            font-size: 2.2em;
        }

        .content p, .content li {
            line-height: 1.8;
            color: #555;
            font-size: 1.1em;
        }

        .vision-section, .impact-section {
            margin-top: 30px;
            text-align: center;
        }

        .vision-section h3, .impact-section h3 {
            color: #007BFF;
            font-size: 1.8em;
            margin-bottom: 15px;
        }

        .vision-section p, .impact-section p {
            margin: 0 auto;
            max-width: 700px;
        }

        .testimonials-section {
            margin-top: 50px;
        }

        .testimonial-box {
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .testimonial-box p {
            font-style: italic;
            font-size: 1.1em;
            margin: 0 0 10px;
        }

        .testimonial-box .client-name {
            font-weight: bold;
            color: #007BFF;
        }

        ul {
            list-style-type: disc;
            padding-left: 40px;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 0.9em;
            box-sizing: border-box;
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

        .social-media {
            margin-top: 10px;
        }

        .social-media a img {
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

    <div class="content">
        <h2>About Us</h2>
        <p>Welcome to EventCorp, your trusted partner in planning and executing events that leave lasting impressions. Established with a mission to bring people together and create meaningful moments, we are proud to offer full-service event management for corporate events, weddings, birthdays, charity events, and more.</p>

        <p>At EventCorp, we believe that every event tells a story. Our experienced team of planners, designers, and coordinators work collaboratively to ensure that each event reflects the unique vision of our clients, while providing flawless execution from start to finish.</p>

        <div class="vision-section">
            <h3>Our Vision</h3>
            <p>To be a leading global event management company, renowned for creativity, innovation, and delivering unforgettable experiences for our clients. We strive to transform ordinary events into extraordinary experiences through passion, precision, and a focus on exceptional customer service.</p>
        </div>

        <p>We handle every detail with professionalism and care, offering services that range from venue selection and vendor coordination to theme development and on-site management. Our goal is to ensure that you can relax and enjoy the event, knowing that everything is in expert hands.</p>

        <p>Our services are driven by key values that set us apart in the industry:</p>
        <ul>
            <li><strong>Attention to Detail:</strong> No aspect is too small when it comes to making your event special.</li>
            <li><strong>Creativity:</strong> We love to think outside the box and bring fresh ideas to each event we plan.</li>
            <li><strong>Client-Centered Service:</strong> We work closely with you to understand your vision and exceed your expectations.</li>
            <li><strong>Sustainability:</strong> We are committed to environmentally responsible event practices.</li>
        </ul>

        <div class="impact-section">
            <h3>Our Impact</h3>
            <p>EventCorp has successfully managed over 500 events, bringing joy, celebration, and meaningful connections to thousands of attendees. We are committed to continuing our journey of innovation and excellence in the event industry, creating events that inspire and bring communities together.</p>
        </div>

        <div class="testimonials-section">
            <h3>What Our Clients Say</h3>

            <div class="testimonial-box">
                <p>"EventCorp transformed our annual gala into an unforgettable experience. From the décor to the coordination, everything was seamless. Our guests were blown away!"</p>
                <span class="client-name">– Sarah K., Corporate Client</span>
            </div>

            <div class="testimonial-box">
                <p>"We entrusted EventCorp with our wedding, and they exceeded all expectations. It was the most beautiful day of our lives, and we couldn’t have done it without their expertise."</p>
                <span class="client-name">– Emily and James, Wedding Clients</span>
            </div>

            <div class="testimonial-box">
                <p>"I’ve never seen a team more dedicated to ensuring every detail was perfect. Our conference ran smoothly, and the feedback from attendees was phenomenal."</p>
                <span class="client-name">– Michael L., Event Coordinator</span>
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

</body>
</html>
