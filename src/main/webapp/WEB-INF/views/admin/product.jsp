<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    Product editProduct = (Product) request.getAttribute("product");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Product Management</title>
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
        .form-box { background: white; padding: 20px; border-radius: 5px; margin-bottom: 20px; }
        h2 { color: #333; margin-top: 0; }
        input, select { padding: 8px; margin: 5px 0; width: 300px; }
        button { background: #667eea; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #764ba2; }
        table { width: 100%; background: white; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        a { color: #667eea; text-decoration: none; margin: 0 5px; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<div class="header">
    <h1>🛍️ Fashion Store - Admin Panel</h1>
</div>

<div class="nav">
    <a href="<%= request.getContextPath() %>/dashboard">🏠 Dashboard</a>
    <a href="<%= request.getContextPath() %>/admin/category">📁 Categories</a>
    <a href="<%= request.getContextPath() %>/admin/product" class="active">📦 Products</a>
    <a href="<%= request.getContextPath() %>/admin/reports">📊 Reports</a>
    <a href="<%= request.getContextPath() %>/shop">🛍️ Shop</a>
    <a href="<%= request.getContextPath() %>/logout">🚪 Logout</a>
</div>

<div class="container">

<div class="form-box">
<div class="form-box">
    <h2><%= editProduct != null ? "Edit Product" : "Add Product" %></h2>
    
    <form method="post">
        <% if (editProduct != null) { %>
            <input type="hidden" name="productId" value="<%= editProduct.getProductId() %>">
        <% } %>
        
        Product Name: <br>
        <input type="text" name="productName" value="<%= editProduct != null ? editProduct.getProductName() : "" %>" required><br>
        
        Price: <br>
        <input type="number" step="0.01" name="price" value="<%= editProduct != null ? editProduct.getPrice() : "" %>" required><br>
        
        Unit: <br>
        <input type="text" name="unit" value="<%= editProduct != null ? editProduct.getUnit() : "" %>" required><br>
        
        Discount (%): <br>
        <input type="number" step="0.01" name="discount" value="<%= editProduct != null ? editProduct.getDiscount() : "0" %>" required><br>
        
        Image URL: <br>
        <input type="text" name="image" value="<%= editProduct != null ? editProduct.getImage() : "" %>"><br>
        
        Category: <br>
        <select name="categoryId" required>
            <option value="">Select Category</option>
            <% if (categories != null) {
                for (Category c : categories) { %>
                    <option value="<%= c.getCategoryId() %>" 
                        <%= editProduct != null && editProduct.getCategoryId() == c.getCategoryId() ? "selected" : "" %>>
                        <%= c.getCategoryName() %>
                    </option>
            <% }} %>
        </select><br>
        
        Stock: <br>
        <input type="number" name="stock" value="<%= editProduct != null ? editProduct.getStock() : "0" %>" required><br><br>
        
        <button type="submit"><%= editProduct != null ? "Update" : "Add" %> Product</button>
        <% if (editProduct != null) { %>
            <a href="<%= request.getContextPath() %>/admin/product"><button type="button">Cancel</button></a>
        <% } %>
    </form>
</div>
    
<div class="form-box">
    <h2>All Products</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Unit</th>
            <th>Discount</th>
            <th>Stock</th>
            <th>Category</th>
            <th>Actions</th>
        </tr>
        <% if (products != null) {
            for (Product p : products) { %>
                <tr>
                    <td><%= p.getProductId() %></td>
                    <td><%= p.getProductName() %></td>
                    <td>₹<%= String.format("%.2f", p.getPrice()) %></td>
                    <td><%= p.getUnit() %></td>
                    <td><%= p.getDiscount() %>%</td>
                    <td><%= p.getStock() %></td>
                    <td>
                        <% if (categories != null) {
                            for (Category c : categories) {
                                if (c.getCategoryId() == p.getCategoryId()) {
                                    out.print(c.getCategoryName());
                                    break;
                                }
                            }
                        } %>
                    </td>
                    <td>
                        <a href="product?action=edit&id=<%= p.getProductId() %>">Edit</a>
                        <a href="product?action=delete&id=<%= p.getProductId() %>" 
                           onclick="return confirm('Delete this product?')">Delete</a>
                    </td>
                </tr>
        <% }} %>
    </table>
</div>

</div>
</body>
</html>
