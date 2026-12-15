# FoodieHub (Java 17)

A small Java web application for practicing Maven, Jenkins and Tomcat 9 deployment.

## Requirements
- JDK 17 or newer
- Maven 3.8+
- Apache Tomcat 9.x

## Build
```bash
mvn clean package
```

The WAR file is created at `target/foodiehub.war`.

## Deploy to Tomcat 9
Copy `target/foodiehub.war` into Tomcat's `webapps` directory, then open:

`http://YOUR_SERVER:8090/foodiehub/`

Use your actual Tomcat port and server address.

This is a learning demo only. It does not use a database or process real payments.
