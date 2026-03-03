<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.fashionstore.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    boolean isAdmin = "ADMIN".equals(user.getRole());
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1000px; margin: 0 auto; padding: 20px; }
        .header { background: white; padding: 30px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center; }
        h2 { color: #667eea; margin: 0 0 10px 0; }
        .role { color: #666; font-size: 1.1em; }
        .menu { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .menu-item { background: white; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1); transition: 0.3s; }
        .menu-item:hover { transform: translateY(-5px); box-shadow: 0 6px 12px rgba(0,0,0,0.15); }
        .menu-item a { text-decoration: none; color: #333; display: block; }
        .menu-item .icon { font-size: 3em; margin-bottom: 10px; }
        .menu-item h3 { margin: 0; color: #667eea; }
        .logout { background: #e74c3c; color: white; padding: 12px 30px; border: none; border-radius: 5px; text-decoration: none; display: inline-block; margin-top: 20px; }
        .logout:hover { background: #c0392b; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>Welcome, <%= user.getUsername() %>! 👋</h2>
            <div class="role">Role: <%= user.getRole() %></div>
        </div>
        
        <div class="menu">
            <div class="menu-item">
                <a href="<%= request.getContextPath() %>/shop">
                    <div class="icon">🛍️</div>
                    <h3>Shop</h3>
                    <p>Browse Products</p>
                </a>
            </div>
            
            <div class="menu-item">
                <a href="<%= request.getContextPath() %>/cart">
                    <div class="icon">🛒</div>
                    <h3>Cart</h3>
                    <p>View Cart</p>
                </a>
            </div>
            
            <% if (isAdmin) { %>
                <div class="menu-item">
                    <a href="<%= request.getContextPath() %>/admin/category">
                        <div class="icon">📁</div>
                        <h3>Categories</h3>
                        <p>Manage Categories</p>
                    </a>
                </div>
                
                <div class="menu-item">
                    <a href="<%= request.getContextPath() %>/admin/product">
                        <div class="icon">📦</div>
                        <h3>Products</h3>
                        <p>Manage Products</p>
                    </a>
                </div>
                
                <div class="menu-item">
                    <a href="<%= request.getContextPath() %>/admin/reports">
                        <div class="icon">📊</div>
                        <h3>Reports</h3>
                        <p>View Reports</p>
                    </a>
                </div>
            <% } %>
        </div>
        
        <div style="text-align:center;">
            <a href="<%= request.getContextPath() %>/logout" class="logout">Logout</a>
        </div>
    </div>
</body>
</html>
