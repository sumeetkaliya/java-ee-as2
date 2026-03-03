<%@ page import="java.util.List" %> 
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    List<com.fashionstore.model.Category> categories =
        (List<com.fashionstore.model.Category>) request.getAttribute("categories");
%>

<html>
<head>
    <title>Category Management</title>
</head>
<body>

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

<hr>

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

</body>
</html>