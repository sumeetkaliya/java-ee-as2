<%-- 
    Document   : login
    Created on : 03-Mar-2026, 3:33:56 pm
    Author     : cordadev
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Login</title>
</head>
<body>

<h2>Fashion Store - Login</h2>

<% if (request.getAttribute("error") != null) { %>
    <p style="color:red;"><%= request.getAttribute("error") %></p>
<% } %>

<form method="post" action="login">

    Login ID: <input type="text" name="loginId" required><br><br>
    Password: <input type="password" name="password" required><br><br>

    <input type="submit" value="Login">

</form>

</body>
</html>
