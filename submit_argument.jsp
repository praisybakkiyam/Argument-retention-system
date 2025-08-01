<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Submit Argument</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #00bcd4, #2196f3);
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            width: 400px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        h2 {
            color: #2196f3;
            text-align: center;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }
        button, .link-button {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #2196f3;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
        }
        button:hover, .link-button:hover {
            background-color: #1976d2;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Submit New Argument</h2>
    <form action="submitArgument" method="post">
        <label for="title">Title:</label>
        <input type="text" name="title" required>

        <label for="content">Content:</label>
        <textarea name="content" rows="5" required></textarea>

       <button type="submit">Submit</button>
       <a href="submittedArguments" style="text-decoration:none;">
           <button type="button">View Submitted Arguments</button>
       </a>

    </form>

</div>
</body>
</html>
