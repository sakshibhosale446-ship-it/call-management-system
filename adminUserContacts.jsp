<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<html>
<head>
<meta charset="UTF-8">
<title>User Contacts</title>
<style>
body { font-family: Arial; background:#eef6f3; padding:20px }
table { width:100%; background:white; border-collapse:collapse }
th, td { padding:10px; border:1px solid #ccc }
th { background:#145a32; color:white }
a { margin:0 5px; text-decoration:none }
</style>
</head>

<body>

<h2>Contacts of <%= request.getAttribute("username") %></h2>

<a href="adminAddContact.jsp?userId=<%=request.getAttribute("userId")%>">
➕ Add Contact</a>

<table>
<tr>
<th>Name</th><th>Phone</th><th>Email</th><th>Action</th>
</tr>

<%
ArrayList<String[]> list =
(ArrayList<String[]>)request.getAttribute("contacts");

for(String[] c : list){
%>
<tr>
<td><%=c[1]%></td>
<td><%=c[2]%></td>
<td><%=c[3]%></td>
<td>
<a href="adminEditContact?id=<%=c[0]%>">✏️ Edit</a>
<a href="adminDeleteContact?id=<%=c[0]%>">🗑️ Delete</a>
</td>
</tr>
<% } %>
</table>

<br>
<a href="adminDashboard">⬅ Back to Dashboard</a>

</body>
</html>
