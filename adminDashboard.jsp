<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #1f4037, #99f2c8);
        }

        .header {
            background: #145a32;
            color: white;
            padding: 18px;
            text-align: center;
            font-size: 24px;
        }

        .container {
            padding: 30px;
        }

        .stats {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            flex: 1;
            background: white;
            padding: 25px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        }

        .card h3 {
            color: #145a32;
            margin-bottom: 10px;
        }

        .card p {
            font-size: 34px;
            font-weight: bold;
        }

        table {
            width: 100%;
            background: white;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background: #145a32;
            color: white;
            padding: 12px;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        .logout {
            text-align: right;
            margin-top: 20px;
        }

        .logout a {
            background: #c0392b;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
        }

        .logout a:hover {
            background: #922b21;
        }
    </style>
</head>

<body>

<div class="header">
    Admin Dashboard
</div>

<div class="container">

    <div class="stats">
        <div class="card">
            <h3>Total Users</h3>
            <p><%= request.getAttribute("totalUsers") %></p>
        </div>

        <div class="card">
            <h3>Total Contacts</h3>
            <p><%= request.getAttribute("totalContacts") %></p>
        </div>
    </div>

    <h2>Contacts per User</h2>

    <table>
        <tr>
            <th>Username</th>
            <th>Total Contacts</th>
        </tr>

        <%
            ArrayList<String[]> list =
                (ArrayList<String[]>) request.getAttribute("contactsPerUser");

            for (String[] row : list) {
        %>
        <tr>
<td>
  <a href="adminViewContacts?username=<%= row[0] %>">
      <%= row[0] %>
  </a>
</td>

           
            <td><%= row[1] %></td>
        </tr>
        <% } %>
    </table>

    <div class="logout">
        <a href="login.html">Logout</a>
    </div>

</div>

</body>
</html>
