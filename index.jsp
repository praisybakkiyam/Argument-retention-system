<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Argument Retention System</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #00c6ff, #0072ff);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }

        .container {
            background-color: #fff;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            text-align: center;
            max-width: 600px;
            width: 90%;
        }

        h1 {
            margin-bottom: 20px;
            color: #0072ff;
        }

        p {
            font-size: 16px;
            color: #444;
            margin-bottom: 30px;
        }

        a.login-link {
            display: inline-block;
            background-color: #0072ff;
            color: #fff;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        a.login-link:hover {
            background-color: #005bb5;
        }

        footer {
            position: absolute;
            bottom: 20px;
            width: 100%;
            text-align: center;
            color: #f0f0f0;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Argument Retention System</h1>
        <p>
            Welcome to the secure and efficient cloud-based Argument Retention System.<br>
            This system enables encrypted data sharing and replication across multiple cloud platforms.
        </p>
        <a class="login-link" href="hello.jsp">Click here to Login / Register</a>
    </div>

    <footer>
        &copy; 2025 Argument Retention System. All rights reserved.
    </footer>
</body>
</html>
