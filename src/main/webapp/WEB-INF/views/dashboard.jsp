<%-- 
    Document   : dashboard
    Created on : 03-Mar-2026, 3:35:58 pm
    Author     : cordadev
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.fashionstore.model.User" %>

<%
    User user = (User) session.getAttribute("loggedUser");
%>

<html>
<head>
    <title>Dashboard</title>
</head>
<body>

<h2>Welcome, <%= user.getUsername() %>!</h2>

<p>Your Role: <%= user.getRole() %></p>

<a href="logout">Logout</a>

</body>
</html>
