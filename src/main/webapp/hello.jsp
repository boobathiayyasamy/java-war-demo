<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hello World - Servlet Response</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 600px; margin: 0 auto; text-align: center; }
        .message { 
            background-color: #f0f8ff; 
            padding: 20px; 
            border-radius: 8px; 
            margin: 20px 0; 
        }
        .back-link { 
            color: #4CAF50; 
            text-decoration: none; 
            font-weight: bold; 
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Servlet Response</h1>
        
        <div class="message">
            <h2>${message}</h2>
            <p>Generated at: ${timestamp}</p>
        </div>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>