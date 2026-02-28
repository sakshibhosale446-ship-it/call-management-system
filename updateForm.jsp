<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Contact | Contact Management System</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(to right, #2c3e50, #3498db);
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .update-box {
            background: #ffffff;
            width: 420px;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.25);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #3498db;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 12px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #2980b9;
        }

        .back-link {
            margin-top: 15px;
            text-align: center;
        }

        .back-link a {
            text-decoration: none;
            color: #3498db;
            font-weight: bold;
        }

        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="update-box">
    <h2>Update Contact</h2>

    <form action="updateContact" method="post">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">

        <label>Name</label>
        <input type="text" name="name"
               value="<%= request.getAttribute("name") %>" required>

        <label>Phone</label>
        <input type="text" name="phone"
               value="<%= request.getAttribute("phone") %>">

        <label>Email</label>
        <input type="text" name="email"
               value="<%= request.getAttribute("email") %>">

        <label>Address</label>
        <input type="text" name="address"
               value="<%= request.getAttribute("address") %>">

        <label>Notes</label>
        <input type="text" name="notes"
               value="<%= request.getAttribute("notes") %>">

        <button type="submit">✔ Update Contact</button>
    </form>

    <div class="back-link">
        <a href="index.html">⬅ Back to Home</a>
    </div>
</div>

</body>
</html>
