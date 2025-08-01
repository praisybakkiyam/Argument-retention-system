<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Submitted Arguments</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #00c6ff, #0072ff);
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .container {
            background: white;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            width: 80%;
            max-width: 800px;
        }
        h2 {
            text-align: center;
            color: #0072ff;
        }
        .argument {
            padding: 15px;
            border-bottom: 1px solid #ccc;
        }
        .argument:last-child {
            border-bottom: none;
        }
        .title {
            font-weight: bold;
            font-size: 18px;
        }
        .timestamp {
            font-size: 12px;
            color: gray;
        }
        .logout-btn {
            margin-top: 30px;
            display: block;
            width: 100%;
            padding: 12px;
            font-size: 16px;
            color: white;
            background-color: #0072ff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Submitted Arguments</h2>

    <%
        List<Map<String, String>> arguments = (List<Map<String, String>>) request.getAttribute("arguments");
        if (arguments == null || arguments.isEmpty()) {
    %>
        <p style="text-align:center; font-style:italic;">No arguments submitted yet.</p>
    <%
        } else {
            for (Map<String, String> argument : arguments) {
    %>
        <div class="argument">
            <div class="title"><%= argument.get("title") %></div>
            <div class="timestamp"><%= argument.get("created_at") %></div>
            <div><%= argument.get("content") %></div>
        </div>
    <%
            }
        }
    %>

    <a class="logout-btn" href="logout.jsp">Logout</a>
</div>
</body>
</html>