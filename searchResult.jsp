<%@ page import="java.util.*" %>

<html>
<head>
    <title>Search Result</title>
</head>
<body>

<h2>Search Results</h2>

<%
    ArrayList<String[]> contacts =
        (ArrayList<String[]>) request.getAttribute("contacts");

    if (contacts == null || contacts.isEmpty()) {
%>
        <p style="color:red;">No contact found.</p>
<%
    } else {
%>
        <table border="1" cellpadding="8">
            <tr>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Address</th>
                <th>Notes</th>
            </tr>

            <%
                for (String[] c : contacts) {
            %>
            <tr>
                <td><%= c[0] %></td>
                <td><%= c[1] %></td>
                <td><%= c[2] %></td>
                <td><%= c[3] %></td>
                <td><%= c[4] %></td>
            </tr>
            <% } %>
        </table>
<%
    }
%>

<br>
<a href="index.html">⬅ Back to Home</a>

</body>
</html>
