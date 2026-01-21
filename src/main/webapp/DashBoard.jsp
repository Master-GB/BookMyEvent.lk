<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Event Management Dashboard</title>

    
    <style>
    	header h1{  	
    		font-size:50px;
    	}
    
    	 .container {
            padding: 30px;
            background-image: url("images/dashboard/main_bck2.jpg"); */
            background-size: cover;
            background-position: center;
            /*color: dark;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.8);*/
            margin-top: 10px;
        }
 		
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #007BFF;
            color: white;
            padding: 20px 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header-left {
            display: flex;
            align-items: center;
            margin-left: 20px;
        }
        .header-left img {
            height: 50px;
            margin-right: 15px;
        }
        .header-center {
            text-align: center;
            flex: 1;
        }
        .header-center h1 {
            margin: 0;
            font-size: 24px;
        }
        .header-center p {
            margin: 0;
            font-size: 16px;
        }
        .header-right {
            margin-right: 20px;
        }
        .header-right a {
            color: white;
            text-decoration: none;
            background-color: #ff4d4d;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: bold;
            margin-left: 10px;
        }
        .header-right a:hover {
            background-color: #ff3333;
        }

       
        nav {
            background-color: #343a40;
            text-align: center;
            padding: 10px;
            box-shadow: 20px 15px 20px 6px rgb(0, 0, 0) 
        }
        nav a {
            color: white;
            padding: 14px 20px;
            text-decoration: none;
            display: inline-block;
        }
        nav a:hover {
            background-color: #007BFF;
        }

        
        .slider {
		    position: relative;
		    width: 100%;
		    height: 400px;
		    overflow: hidden;
		}
		
		.slides {
		    display: flex;
		    transition: transform 0.5s ease-in-out;
		    width: 100%; 
		}
		
		.slide {
		    width: 100%; 
		    flex-shrink: 0;
		    display: none;
		}
		
		.slide.active {
		    display: block; 
		}
		
		.slide img {
		    width: 100%;
		    height: 100%;
		    object-fit: cover;
		}
		
		.dots {
		    text-align: center;
		    margin-top: 10px;
		}
		
		.dot {
		    height: 10px;
		    width: 10px;
		    margin: 0 2px;
		    background-color: #bbb;
		    border-radius: 50%;
		    display: inline-block;
		    cursor: pointer;
		}
		
		.dot.active {
		    background-color: #007BFF;
		}
		        
        
        .prev, .next {
            cursor: pointer;
            position: absolute;
            top: 50%;
            width: auto;
            padding: 16px;
            margin-top: -22px; 
            white-space: nowrap;
            font-size: 30px;
            font-weight: bold;
            transition: 0.6s ease;
            background-color: transparent;
            color: white;
        }

        .prev:hover, .next:hover {
            background-color: rgba(0, 0, 0, 0.8);
        }

        .prev {
            left: 0;
        }
        
        .next {
            right: 0;
        }

        .events-section {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .event-card {
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            display: flex;
            margin-bottom: 20px;
        }

        .event-card-left {
            flex-direction: row;
            background-color: rgba(204, 238, 255,0.5);
        }

        .event-card-right {
            flex-direction: row-reverse;
            background-color: rgba(153, 255, 255,0.5)
        }

        .event-image {
            flex: 1;
        }

        .event-image img {
            width: 100%;
            height: 300px; 
            object-fit: cover;
        }

        .event-details {
            flex: 2;
            padding: 26px;
            color: black;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .event-details h4 {
            margin: 0;
            font-size: 22px;
            color: #007BFF;
        }

        .event-details p {
            font-size: 17px;
            margin-top: 10px;
            font-color:black;
        }

        .event-details button {
            padding: 10px 15px;
            background-color: #007BFF;
            border: none;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 15px;
        }

        .event-details button:hover {
            background-color: #0056b3;
        }

        
        footer {
            background-color: #343a40;
            color: white;
            text-align: center;
            padding: 20px;
            position: relative;
            bottom: 0;
            width: 97.3%;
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
            margin: 0 5px;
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
            <a href=CustomerCreate.jsp>Request Event</a>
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
 
    <div class="slider">
        <a class="prev" onclick="plusDivs(-1)">&#10094;</a>
        <a class="next" onclick="plusDivs(1)">&#10095;</a>
        <div class="slides">
            <div class="slide">
                <img src="images/dashboard/slide_1.jpg" alt="Slide 1">
            </div>
            <div class="slide">
                <img src="images/dashboard/slide_2.jpg" alt="Slide 2">
            </div>
            <div class="slide">
                <img src="images/dashboard/slide_3.jpg" alt="Slide 3">
            </div>
            <div class="slide">
                <img src="images/dashboard/slide_4.jpg" alt="Slide 4">
            </div>
            <div class="slide">
                <img src="images/dashboard/slide_7.jpg" alt="Slide 5">
            </div>
        </div>
        	<div class="dots">
			    <span class="dot" onclick="currentSlide(0)"></span>
			    <span class="dot" onclick="currentSlide(1)"></span>
			    <span class="dot" onclick="currentSlide(2)"></span>
			    <span class="dot" onclick="currentSlide(3)"></span>
			    <span class="dot" onclick="currentSlide(4)"></span>
			</div>

   	 </div>

    <script>
	    let slideIndex = 0;
	    const slides = document.querySelectorAll(".slide");
	    const dots = document.querySelectorAll(".dot");
	    const totalSlides = slides.length;
	
	    function showSlide(index) {
	        slideIndex = (index + totalSlides) % totalSlides; // Ensure index wraps around
	
	        slides.forEach((slide, i) => {
	            slide.classList.remove('active'); // Hide all slides
	            dots[i].classList.remove('active'); // Deactivate all dots
	        });
	
	        slides[slideIndex].classList.add('active'); // Show the current slide
	        dots[slideIndex].classList.add('active'); // Activate the current dot
	    }
	
	    // Show the next slide
	    function nextSlide() {
	        showSlide(slideIndex + 1);
	    }
	
	    // Show the previous slide
	    function prevSlide() {
	        showSlide(slideIndex - 1);
	    }
	
	    // Set up auto slide transition every 5 seconds
	    let autoSlideInterval = setInterval(nextSlide, 5000);
	
	    // Allow manual control with arrows
	    document.querySelector(".prev").addEventListener("click", () => {
	        prevSlide();
	        resetAutoSlide();
	    });
	    document.querySelector(".next").addEventListener("click", () => {
	        nextSlide();
	        resetAutoSlide();
	    });
	
	    // Dots navigation
	    dots.forEach((dot, i) => {
	        dot.addEventListener("click", () => {
	            showSlide(i);
	            resetAutoSlide();
	        });
	    });
	
	    // Reset the auto slide timer when manually controlled
	    function resetAutoSlide() {
	        clearInterval(autoSlideInterval);
	        autoSlideInterval = setInterval(nextSlide, 5000);
	    }
	
	    // Start the slider by showing the first slide
	    showSlide(slideIndex);


    </script>


    <div class="container">
        <h1>Available Events</h1>
        <div class="events-section">
            <!-- Event 1 (Left) -->
            <div class="event-card event-card-left">
                <div class="event-image">
                    <img src="images/dashboard/event1.jpg" alt="Event 1">
                </div>
                <div class="event-details">
                    <h4>Birth Day Event</h4>
                    <p>A birthday is more than just a milestone; it's a celebration of life. As an event management company, 
                       we specialize in creating unforgettable birthday experiences, whether it's an intimate gathering or a large party.
                       From personalized themes, decorations, and entertainment to catering and venue selection, we handle all the details 
                        to ensure your birthday is as unique and special as the person being celebrated.</p>
                    <button onclick="location.href='BirthdayEvent.jsp'">View Details</button>
                </div>
            </div>

            <!-- Event 2 (Right) -->
            <div class="event-card event-card-right">
                <div class="event-image">
                    <img src="images/dashboard/event2.jpg" alt="Event 2">
                </div>
                <div class="event-details">
                    <h4>Wedding Event</h4>
                    <p>A wedding is a cherished celebration of love and commitment, and we take pride in making 
                    it a perfect day for every couple. From selecting the ideal designing stunning 
                    arrangements to personalizing decorate and coordinating every detail, we craft weddings that reflect 
                    your unique story. Our expert team ensures that every aspect, from the ceremony to the reception, 
                    runs flawlessly, allowing you and your guests to fully enjoy the beauty, love, and joy of this unforgettable occasion.</p>
                    <button onclick="location.href='WeddingEvent.jsp?id=2'">View Details</button>
                </div>
            </div>

            <!-- Event 3 (Left) -->
            <div class="event-card event-card-left">
                <div class="event-image">
                    <img src="images/dashboard/event3.jpg" alt="Event 3">
                </div>
                <div class="event-details">
                    <h4>Corporate Events</h4>
                    <p>Whether it's a business conference, seminar, product launch, or team-building retreat, 
                    corporate events are an essential part of business growth and networking. Our corporate event 
                    management services focus on professional excellence, providing strategic planning, cutting-edge 
                    technology, and tailored themes to meet the unique objectives of your company. We deliver events 
                    that inspire, engage, and leave a lasting impact on attendees.</p>
                    <button onclick="location.href='CorporateEvent.jsp?id=3'">View Details</button>
                </div>
            </div>

            <!-- Event 4 (Right) -->
            <div class="event-card event-card-right">
                <div class="event-image">
                    <img src="images/dashboard/event4.jpg" alt="Event 4">
                </div>
                <div class="event-details">
                    <h4>Cultural and Arts Events</h4>
                    <p >Cultural and arts events are a celebration of heritage, creativity, and expression. 
                    Whether it's a music festival, art exhibition, theater production, or cultural fair, we design 
                    and manage events that capture the essence of creativity and culture. Our team ensures that the 
                    ambiance, performances, and attendee experiences are perfectl to reflect the cultural richness of the occasion.</p>
                    <button onclick="location.href='CulturalEvent.jsp?id=4'">View Details</button>
                </div>
            </div>

            <!-- Event 5 (Left) -->
            <div class="event-card event-card-left">
                <div class="event-image">
                    <img src="images/dashboard/event5.jpg" alt="Event 5">
                </div>
                <div class="event-details">
                    <h4>Sports Events</h4>
                    <p>From local sports competitions to large-scale tournaments, we manage every aspect of sporting events, 
                    ensuring they run smoothly. Our services include venue arrangements, athlete coordination, audience engagement, 
                    and live broadcasting solutions. We focus on logistics, safety, and an engaging fan experience, leaving athletes 
                    and spectators to enjoy the excitement and spirit of the game.</p>
                    <button onclick="location.href='SportEvent.jsp?id=5'">View Details</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2024 EventCorp. All Rights Reserved.</p>
        <p><a href="privacy-policy.jsp">Privacy Policy</a> | <a href="terms-of-service.jsp">Terms of Service</a></p>
        <p>Contact Us: <br>
            Email: <a href="https://mail.google.com/" target="_blank">info@eventcorp.com</a> | 
            Phone: +9477 212 9380 | 
            Location: 100 Main Street, 11,Colombo,Sri Lanka
        </p>
        <div class="social-media">
            <a href="https://facebook.com" target="_blank"><img src="images/dashboard/facebook-logo.png" alt="Facebook"></a>
            <a href="https://twitter.com" target="_blank"><img src="images/dashboard/twitter-icon.webp" alt="Twitter"></a>
            <a href="https://instagram.com" target="_blank"><img src="images/dashboard/nstagram-logo1-.webp" alt="Instagram" ></a>
        </div>
    </footer>

    <script>
        // Image Slider Logic
       /* let slideIndex = 0;
        showSlides();

        function showSlides() {
            let slides = document.querySelectorAll(".slide");
            let dots = document.querySelectorAll(".dot");
            for (let i = 0; i < slides.length; i++) {
                slides[i].style.display = "none";  
            }
            slideIndex++;
            if (slideIndex > slides.length) {slideIndex = 1}    
            for (let i = 0; i < dots.length; i++) {
                dots[i].className = dots[i].className.replace(" active", "");
            }
            slides[slideIndex - 1].style.display = "block";  
            dots[slideIndex - 1].className += " active";
            setTimeout(showSlides, 5000); // Change image every 5 seconds
        }

        function currentSlide(n) {
            slideIndex = n;
            showSlides();
        }*/
    </script>
</body>
</html> 