<%@ page import="java.util.Map" %>
<%@ page import="com.fashionstore.model.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    User user = (User) session.getAttribute("loggedUser");
    double subtotal = 0;
    if (cart != null) {
        for (CartItem item : cart.values()) {
            subtotal += item.getSubtotal();
        }
    }
    double tax = subtotal * 0.18;
    double total = subtotal + tax;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #667eea; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { margin: 0; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; }
        .container { max-width: 1000px; margin: 20px auto; padding: 0 20px; }
        table { width: 100%; background: white; border-collapse: collapse; margin-bottom: 20px; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        input { width: 60px; padding: 5px; }
        button { background: #667eea; color: white; padding: 8px 15px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #764ba2; }
        .summary { background: white; padding: 20px; border-radius: 5px; }
        .summary h3 { margin-top: 0; }
        .summary div { display: flex; justify-content: space-between; margin: 10px 0; }
        .total { font-size: 1.3em; font-weight: bold; color: #667eea; border-top: 2px solid #ddd; padding-top: 10px; }
        .checkout-btn { background: #27ae60; padding: 15px 30px; font-size: 1.1em; width: 100%; margin-top: 15px; }
        .checkout-btn:hover { background: #229954; }
        .empty { text-align: center; padding: 50px; background: white; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🛒 Shopping Cart</h1>
        <div class="nav">
            <a href="<%= request.getContextPath() %>/shop">Continue Shopping</a>
            <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
        </div>
    </div>
    
    <div class="container">
        <% if (cart == null || cart.isEmpty()) { %>
            <div class="empty">
                <h2>Your cart is empty</h2>
                <p><a href="<%= request.getContextPath() %>/shop"><button>Start Shopping</button></a></p>
            </div>
        <% } else { %>
            <table>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Discount</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Actions</th>
                </tr>
                <% for (CartItem item : cart.values()) {
                    Product p = item.getProduct(); %>
                    <tr>
                        <td><%= p.getProductName() %></td>
                        <td>₹<%= String.format("%.2f", p.getPrice()) %></td>
                        <td><%= p.getDiscount() %>%</td>
                        <td>
                            <form action="<%= request.getContextPath() %>/cart" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="productId" value="<%= p.getProductId() %>">
                                <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= p.getStock() %>">
                                <button type="submit">Update</button>
                            </form>
                        </td>
                        <td>₹<%= String.format("%.2f", item.getSubtotal()) %></td>
                        <td>
                            <form action="<%= request.getContextPath() %>/cart" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="productId" value="<%= p.getProductId() %>">
                                <button type="submit" style="background:#e74c3c;">Remove</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </table>
            
            <div class="summary">
                <h3>Order Summary</h3>
                <div>
                    <span>Subtotal:</span>
                    <span>₹<%= String.format("%.2f", subtotal) %></span>
                </div>
                <div>
                    <span>Tax (18%):</span>
                    <span>₹<%= String.format("%.2f", tax) %></span>
                </div>
                <div class="total">
                    <span>Total:</span>
                    <span>₹<%= String.format("%.2f", total) %></span>
                </div>
                <a href="<%= request.getContextPath() %>/checkout">
                    <button class="checkout-btn">Proceed to Checkout</button>
                </a>
            </div>
        <% } %>
    </div>
</body>
</html>
