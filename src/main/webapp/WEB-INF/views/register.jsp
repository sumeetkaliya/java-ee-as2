<%-- 
    Document   : register
    Created on : 03-Mar-2026, 3:21:43 pm
    Author     : cordadev
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>User Registration</title>
</head>
<body>

<h2>Fashion Store - User Registration</h2>

<% if (request.getAttribute("error") != null) { %>
    <p style="color:red;"><%= request.getAttribute("error") %></p>
<% } %>

<% if (request.getAttribute("message") != null) { %>
    <p style="color:green;"><%= request.getAttribute("message") %></p>
<% } %>

<form method="post" action="register">

    Name: <input type="text" name="username" required><br><br>
    Login ID: <input type="text" name="loginId" required><br><br>
    Password: <input type="password" name="password" required><br><br>

    Security Question:
    <input type="text" name="question"><br><br>

    Security Answer:
    <input type="text" name="answer"><br><br>

    Email: <input type="email" name="email"><br><br>
    Phone: <input type="text" name="phone"><br><br>

    Address: <input type="text" name="address"><br><br>
    City: <input type="text" name="city"><br><br>
    State: <input type="text" name="state"><br><br>
    Country: <input type="text" name="country"><br><br>
    Pin: <input type="text" name="pin"><br><br>

    Birthday: <input type="date" name="birthday"><br><br>

    <input type="submit" value="Register">

</form>

</body>
</html>