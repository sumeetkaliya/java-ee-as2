<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    User user = (User) session.getAttribute("loggedUser");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Shop - Fashion Store</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #667eea; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { margin: 0; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .categories { background: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .categories a { display: inline-block; padding: 8px 15px; margin: 5px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; }
        .categories a:hover { background: #764ba2; }
        .products { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 20px; }
        .product { background: white; padding: 20px; border-radius: 5px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .product h3 { color: #333; margin: 10px 0; }
        .product .price { color: #667eea; font-size: 1.3em; font-weight: bold; }
        .product .discount { color: #e74c3c; font-size: 0.9em; }
        .product form { margin-top: 10px; }
        .product input { width: 60px; padding: 5px; }
        .product button { background: #667eea; color: white; padding: 8px 15px; border: none; border-radius: 5px; cursor: pointer; }
        .product button:hover { background: #764ba2; }
        .stock { color: #27ae60; font-size: 0.9em; }
        .out-of-stock { color: #e74c3c; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🛍️ Fashion Store</h1>
        <div class="nav">
            <span>Welcome, <%= user.getUsername() %>!</span>
            <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
            <a href="<%= request.getContextPath() %>/cart">🛒 Cart</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="categories">
            <strong>Categories:</strong>
            <a href="shop">All Products</a>
            <% if (categories != null) {
                for (Category c : categories) { %>
                    <a href="shop?category=<%= c.getCategoryId() %>"><%= c.getCategoryName() %></a>
            <% }} %>
        </div>
        
        <div class="products">
            <% if (products != null && !products.isEmpty()) {
                for (Product p : products) { %>
                    <div class="product">
                        <% if (p.getImage() != null && !p.getImage().isEmpty()) { %>
                            <img src="<%= p.getImage() %>" alt="<%= p.getProductName() %>" style="width:100%; height:200px; object-fit:cover; border-radius:5px;">
                        <% } else { %>
                            <div style="width:100%; height:200px; background:#ddd; border-radius:5px; display:flex; align-items:center; justify-content:center;">No Image</div>
                        <% } %>
                        
                        <h3><%= p.getProductName() %></h3>
                        <div class="price">₹<%= String.format("%.2f", p.getPrice()) %> / <%= p.getUnit() %></div>
                        
                        <% if (p.getDiscount() > 0) { %>
                            <div class="discount">🎉 <%= p.getDiscount() %>% OFF</div>
                        <% } %>
                        
                        <% if (p.getStock() > 0) { %>
                            <div class="stock">In Stock: <%= p.getStock() %></div>
                            <form action="<%= request.getContextPath() %>/cart" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="<%= p.getProductId() %>">
                                Qty: <input type="number" name="quantity" value="1" min="1" max="<%= p.getStock() %>">
                                <button type="submit">Add to Cart</button>
                            </form>
                        <% } else { %>
                            <div class="out-of-stock">Out of Stock</div>
                        <% } %>
                    </div>
            <% }} else { %>
                <p>No products available.</p>
            <% } %>
        </div>
    </div>
</body>
</html>
