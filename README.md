# Parking Slot Reservation System

## Technologies Used

- Java
- Java Servlets
- JSP
- JDBC
- MySQL
- HTML
- CSS
- Apache Tomcat

## Not Used

- Spring Boot
- Spring MVC
- Spring Security
- Hibernate
- JPA
- Maven
- Gradle
- React
- REST framework
- Servlet Filters

## Architecture

JSP / HTML
    |
    v
Servlet
    |
    v
DAO
    |
    v
JDBC
    |
    v
MySQL

## Project Structure

src/main/java/
  com/parking/model/
  com/parking/dao/
  com/parking/servlet/
  com/parking/util/

src/main/webapp/
  JSP pages
  css/

src/main/resources/
  schema.sql

## Features

1. Dashboard
2. Parking slot availability
3. Slot reservation
4. Reservation conflict checking
5. Booking history
6. Booking cancellation
7. Vehicle check-in
8. Vehicle check-out
9. Automatic parking fee calculation
10. Parking receipt

## Database Setup

Run:

src/main/resources/schema.sql

Then update the MySQL username and password in:

src/main/java/com/parking/util/DBConnection.java

## Required JAR

No build tool is used.

Add MySQL Connector/J manually to the project's classpath or WEB-INF/lib.

The application uses `jakarta.servlet`, so Apache Tomcat 10.1+ is recommended. The Servlet API is supplied by Tomcat.

## Eclipse / Dynamic Web Project

1. Configure Apache Tomcat 10.1+.
2. Create a Dynamic Web Project.
3. Copy the Java source files into the Java source folder.
4. Copy the JSP/CSS files into the web application folder.
5. Add MySQL Connector/J to the build path.
6. Configure MySQL credentials.
7. Run on Tomcat.

Example URL:

http://localhost:8080/ParkingSlotReservation/
