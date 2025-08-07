<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hello World Web App</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 600px; margin: 0 auto; text-align: center; }
        .button { 
            background-color: #4CAF50; 
            color: white; 
            padding: 15px 32px; 
            text-decoration: none; 
            display: inline-block; 
            font-size: 16px; 
            margin: 4px 2px; 
            cursor: pointer; 
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Hello World Web Application</h1>
        <p>This is a simple JSP page.</p>
        <p>Current time: <%= new java.util.Date() %></p>
        
        <a href="hello" class="button">Click here for Servlet Hello World</a>
    </div>
</body>
</html>