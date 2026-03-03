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
    <title>Checkout</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #667eea; color: white; padding: 15px 20px; }
        .container { max-width: 800px; margin: 20px auto; padding: 0 20px; }
        .checkout-form { background: white; padding: 30px; border-radius: 5px; }
        h2 { color: #333; margin-top: 0; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .summary { background: #f9f9f9; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .summary div { display: flex; justify-content: space-between; margin: 8px 0; }
        .total { font-size: 1.3em; font-weight: bold; color: #667eea; border-top: 2px solid #ddd; padding-top: 10px; }
        button { background: #27ae60; color: white; padding: 15px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 1.1em; width: 100%; }
        button:hover { background: #229954; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Checkout</h1>
    </div>
    
    <div class="container">
        <div class="checkout-form">
            <h2>Complete Your Order</h2>
            
            <div class="summary">
                <h3>Order Summary</h3>
                <div><span>Subtotal:</span><span>₹<%= String.format("%.2f", subtotal) %></span></div>
                <div><span>Tax (18%):</span><span>₹<%= String.format("%.2f", tax) %></span></div>
                <div class="total"><span>Total:</span><span>₹<%= String.format("%.2f", total) %></span></div>
            </div>
            
            <form method="post">
                <div class="form-group">
                    <label>Delivery Address:</label>
                    <input type="text" value="<%= user.getAddress() %>, <%= user.getCity() %>, <%= user.getState() %>" readonly>
                </div>
                
                <div class="form-group">
                    <label>Payment Mode:</label>
                    <select name="paymentMode" required>
                        <option value="">Select Payment Mode</option>
                        <option value="COD">Cash on Delivery</option>
                        <option value="CARD">Credit/Debit Card</option>
                        <option value="UPI">UPI</option>
                        <option value="NET_BANKING">Net Banking</option>
                    </select>
                </div>
                
                <button type="submit">Place Order</button>
            </form>
            
            <p style="text-align:center; margin-top:20px;">
                <a href="<%= request.getContextPath() %>/cart" style="color:#667eea;">← Back to Cart</a>
            </p>
        </div>
    </div>
</body>
</html>
