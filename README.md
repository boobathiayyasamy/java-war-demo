# Hello World Web Application

A simple Java web application demonstrating Servlet and JSP functionality using Maven.

## Prerequisites

- Java 21 or higher
- Maven 3.6+
- Apache Tomcat 9.0+ (or any servlet container)

## Project Structure

```
├── pom.xml
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/
│       │       └── HelloWorldServlet.java
│       └── webapp/
│           ├── index.jsp
│           ├── hello.jsp
│           └── WEB-INF/
│               └── web.xml
```

## Features

- **Servlet**: HelloWorldServlet mapped to `/hello` endpoint
- **JSP Pages**: Welcome page and servlet response page
- **Maven WAR packaging**: Ready for deployment

## Build Instructions

1. Clean and compile the project:
   ```bash
   mvn clean compile
   ```

2. Package the application:
   ```bash
   mvn clean package
   ```

   This creates `target/hello-world-webapp.war`

## Deployment & Running

### Using Homebrew Tomcat (macOS)

**Tomcat Installation Path:** `/opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/`

1. Start Tomcat:
   ```bash
   /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/bin/startup.sh
   ```

2. Deploy the WAR file:
   ```bash
   cp target/hello-world-webapp.war /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/webapps/
   ```

3. Access the application:
   - Home page: http://localhost:8080/hello-world-webapp/
   - Servlet endpoint: http://localhost:8080/hello-world-webapp/hello

### Alternative Tomcat Commands

- Start Tomcat (alternative method):
  ```bash
  /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/bin/catalina.sh run
  ```

- Stop Tomcat:
  ```bash
  /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/bin/shutdown.sh
  ```

- Stop Tomcat (alternative method):
  ```bash
  /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/bin/catalina.sh stop
  ```

- View Tomcat logs:
  ```bash
  tail -f /opt/homebrew/Cellar/tomcat@10/10.1.43/libexec/logs/catalina.out
  ```

### Using Other Servlet Containers

The WAR file can be deployed to any servlet container:
- Apache Tomcat
- Eclipse Jetty
- WildFly
- GlassFish

## Application Flow

1. **index.jsp** - Welcome page with link to servlet
2. **HelloWorldServlet** - Processes request and forwards to JSP
3. **hello.jsp** - Displays servlet response with timestamp

## Development

To make changes and redeploy:

1. Make your code changes
2. Rebuild: `mvn clean package`
3. Redeploy the WAR file to Tomcat's webapps directory
4. Tomcat will automatically reload the application

## Troubleshooting

- Ensure Java 21 is installed: `java -version`
- Check Tomcat is running: `ps aux | grep tomcat`
- View Tomcat logs for deployment issues
- Verify WAR file is in webapps directory and extracted