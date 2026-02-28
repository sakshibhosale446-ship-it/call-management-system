<html>
<head>
    <title>Delete Result</title>
</head>
<body>

<h2>Delete Contact</h2>

<%
    Integer rows = (Integer) request.getAttribute("rows");

    if (rows != null && rows > 0) {
%>
    <p style="color:green;">✅ Contact deleted successfully.</p>
<%
    } else {
%>
    <p style="color:red;">❌ No contact found with this name.</p>
<%
    }
%>

<br>
<a href="index.html">⬅ Back to Home</a>

</body>
</html>
