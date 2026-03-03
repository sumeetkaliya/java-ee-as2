<%@ page import="java.util.List" %> 
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    List<com.fashionstore.model.Category> categories =
        (List<com.fashionstore.model.Category>) request.getAttribute("categories");
%>

<html>
<head>
    <title>Category Management</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #667eea; color: white; padding: 15px 20px; }
        .header h1 { margin: 0; display: inline-block; }
        .nav { background: #764ba2; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; padding: 8px 15px; display: inline-block; }
        .nav a:hover { background: #667eea; border-radius: 5px; }
        .nav a.active { background: #667eea; border-radius: 5px; font-weight: bold; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .form-box { background: white; padding: 20px; border-radius: 5px; margin-bottom: 20px; }
        input, select { padding: 8px; margin: 5px 0; }
        button { background: #667eea; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #764ba2; }
        table { width: 100%; background: white; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        a { color: #667eea; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<div class="header">
    <h1>🛍️ Fashion Store - Admin Panel</h1>
</div>

<div class="nav">
    <a href="<%= request.getContextPath() %>/dashboard">🏠 Dashboard</a>
    <a href="<%= request.getContextPath() %>/admin/category" class="active">📁 Categories</a>
    <a href="<%= request.getContextPath() %>/admin/product">📦 Products</a>
    <a href="<%= request.getContextPath() %>/admin/reports">📊 Reports</a>
    <a href="<%= request.getContextPath() %>/shop">🛍️ Shop</a>
    <a href="<%= request.getContextPath() %>/logout">🚪 Logout</a>
</div>

<div class="container">

<div class="form-box">
<h2>Add Category</h2>

<form method="post">
    Category Name:
    <input type="text" name="categoryName" required>
    <br><br>

    Parent Category:
    <select name="parentCategoryId">
        <option value="">None</option>
        <%
            if (categories != null) {
                for (com.fashionstore.model.Category c : categories) {
        %>
            <option value="<%= c.getCategoryId() %>">
                <%= c.getCategoryName() %>
            </option>
        <%
                }
            }
        %>
    </select>

    <button type="submit">Add</button>
</form>
</div>

<div class="form-box">
<h2>All Categories</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Parent ID</th>
        <th> Action </th>
    </tr>

    <%
        if (categories != null) {
            for (com.fashionstore.model.Category c : categories) {
    %>
    <tr>
        <td><%= c.getCategoryId() %></td>
        <td><%= c.getCategoryName() %></td>
       <td>
<%
    String parentName = "None";

    if (c.getParentCategoryId() != null) {
        for (com.fashionstore.model.Category p : categories) {
            if (p.getCategoryId() == c.getParentCategoryId()) {
                parentName = p.getCategoryName();
                break;
            }
        }
    }
%>
<%= parentName %>
</td>
<td>
    <a href="category?action=delete&id=<%= c.getCategoryId() %>"
       onclick="return confirm('Are you sure?')">
        Delete
    </a>
</td>
    </tr>
    <%
            }
        }
    %>

</table>
</div>

</div>

</body>
</html>