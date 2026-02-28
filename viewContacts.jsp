<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Contacts</title>
    <style>
        body { font-family: Arial; background: #f4f6f9; }
        table { width: 95%; margin: auto; border-collapse: collapse; background: white; }
        th, td { padding: 10px; border-bottom: 1px solid #ccc; }
        th { background: #007bff; color: white; }
        tr:hover { background: #f1f1f1; }
        h2 { text-align: center; }
        a { text-decoration: none; }
    </style>
</head>
<body>

<h2>Your Saved Contacts</h2>

<table>
<tr>
    <th>Name</th>
    <th>Phone</th>
    <th>Email</th>
    <th>Address</th>
    <th>DOB</th>
    <th>Notes</th>
</tr>

<%
    List<String[]> contacts = (List<String[]>) request.getAttribute("contacts");

    if (contacts != null && !contacts.isEmpty()) {
        for (String[] c : contacts) {
%>
<tr>
    <td><%= c[0] %></td>
    <td><%= c[1] %></td>
    <td><%= c[2] %></td>
    <td><%= c[3] %></td>
    <td><%= c[4] %></td>
    <td><%= c[5] %></td>
</tr>
<%
        }
    } else {
%>
<tr>
    <td colspan="6" style="text-align:center;">No contacts found</td>
</tr>
<%
    }
%>

</table>

</body>
</html>
