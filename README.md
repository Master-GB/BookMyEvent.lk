# BookMyEvent.lk - Event Management System

![Event Management System](src/main/webapp/images/logo.png)

A comprehensive event management platform that allows users to browse, search, and book various types of events. The system provides full CRUD operations for managing customer information and event details.

## ✨ Features

- **Event Management**
  - Browse different event categories
  - View detailed event information
  - Search functionality

- **Customer Management**
  - User registration
  - Profile management
  - Booking history

- **Event Categories**
  - Birthday Parties
  - Corporate Events
  - Cultural Events
  - Sports Events
  - Wedding Events

## 🛠️ Technologies Used

- **Backend**: Java Servlets, JDBC
- **Frontend**: JSP, HTML5, CSS3
- **Database**: MySQL
- **Build Tool**: Maven
- **Web Server**: Apache Tomcat

## 🚀 Getting Started

### Prerequisites

- Java JDK 11 or higher
- Apache Maven 3.6.0 or higher
- MySQL Server 8.0 or higher
- Apache Tomcat 9.0 or higher

### Installation

1. **Clone the repository**
   ```bash
   git clone [https://github.com/Master-GB/BookMyEvent.lk.git]
2. **Database Setup**
   Create a MySQL database named ```event_management```
   Import the database schema from ```database/event_management.sql```
3. **Configure Database Connection**
   Update the database credentials in ```src/main/java/Event_Manage/ConnectDB.java```
4. **Build the Project**
   ```bash
   mvn clean install
5. **Deploy to Tomcat**
  Copy the generated WAR file to your Tomcat's ```webapps``` directory
  Start the Tomcat server
6. **Access the Application**
  Open your browser and navigate to: ```http://localhost:8080/BookMyEvent.lk/```
