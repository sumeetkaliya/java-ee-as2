<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Integer orderId = (Integer) request.getAttribute("orderId");
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        .success-box { background: white; padding: 50px; border-radius: 10px; text-align: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1); max-width: 500px; }
        .success-icon { font-size: 80px; color: #27ae60; }
        h2 { color: #333; margin: 20px 0; }
        .order-id { background: #f9f9f9; padding: 15px; border-radius: 5px; margin: 20px 0; font-size: 1.2em; }
        button { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; margin: 10px; }
        button:hover { background: #764ba2; }
        a { text-decoration: none; }
    </style>
</head>
<body>
    <div class="success-box">
        <div class="success-icon">✓</div>
        <h2><%= message != null ? message : "Order Placed Successfully!" %></h2>
        <div class="order-id">
            Order ID: <strong>#<%= orderId %></strong>
        </div>
        <p>Thank you for shopping with us!</p>
        <p>Your order has been placed and will be processed soon.</p>
        
        <a href="<%= request.getContextPath() %>/shop"><button>Continue Shopping</button></a>
        <a href="<%= request.getContextPath() %>/dashboard"><button>Go to Dashboard</button></a>
    </div>
</body>
</html>
