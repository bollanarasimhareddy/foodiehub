# FoodieHub – Mini Zomato (Java 21 + Linux + Jenkins)

A small Maven web application packaged as a WAR. It is prepared for a Linux Jenkins agent using Java 21 and Apache Tomcat 9.

## Requirements

- Linux Jenkins agent
- JDK 21 (JAVA_HOME and PATH configured)
- Maven 3.8.8 or later (Maven 3.9.x recommended)
- Apache Tomcat 9.x running on Java 21

Tomcat 9 uses the `javax.servlet` API, which is why this project uses `javax.servlet-api:4.0.1`.
The application is compiled for Java 21, so it must run on Java 21 or newer. It will not run on Java 8.

## Project features

- Restaurant listing
- Sample menu and prices
- Add items to a simple cart
- Order summary and checkout confirmation

This is a learning/demo application. The cart is stored in the browser session and there is no payment gateway or database.

## Build locally on Linux

From the project root:

```bash
java -version
mvn -version
mvn clean package
```

Expected artifact:

```text
target/foodiehub.war
```

## Jenkins setup

1. Push this project to a Git repository.
2. In Jenkins, create a Pipeline job.
3. Configure the job to use the repository containing this `Jenkinsfile`.
4. Ensure the Jenkins agent has JDK 21 and Maven installed and available in `PATH`.
5. Run **Build Now**.

The pipeline checks Java/Maven versions, runs `mvn clean package`, and archives `target/foodiehub.war`.

If Jenkins uses configured JDK/Maven tools instead of system PATH, configure those tools in **Manage Jenkins → Tools** and adapt the Jenkinsfile to the exact tool names in your Jenkins installation.

## Deploy manually to Tomcat

Copy the WAR to the Tomcat server's `webapps` directory:

```bash
sudo cp target/foodiehub.war /opt/apache-tomcat-9.0.124/webapps/
```

Adjust the Tomcat path if your installation is elsewhere. Then open:

```text
http://YOUR_SERVER:8090/foodiehub/
```

You can also deploy through Tomcat Manager, but remote Manager access must be configured securely on the Tomcat server. Do not expose the Manager application to all IP addresses.

## Important

- This project is compiled with Java 21 (`maven.compiler.release=21`).
- Use Java 21 for both Jenkins build and Tomcat runtime.
- Java 21 bytecode cannot run on a Java 8 runtime.
