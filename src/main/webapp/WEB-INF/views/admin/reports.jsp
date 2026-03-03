<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Map<String, Object>> stockReport = (List<Map<String, Object>>) request.getAttribute("stockReport");
    List<Map<String, Object>> visitorReport = (List<Map<String, Object>>) request.getAttribute("visitorReport");
    String reportType = (String) request.getAttribute("reportType");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reports</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }
        .header { background: #667eea; color: white; padding: 15px 20px; }
        .header h1 { margin: 0; display: inline-block; }
        .nav { background: #764ba2; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; padding: 8px 15px; display: inline-block; }
        .nav a:hover { background: #667eea; border-radius: 5px; }
        .nav a.active { background: #667eea; border-radius: 5px; font-weight: bold; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        h2 { color: #333; }
        .report-nav { background: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .report-nav { background: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .report-nav a { display: inline-block; padding: 10px 20px; margin: 5px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; }
        .report-nav a:hover { background: #764ba2; }
        table { width: 100%; background: white; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        .low-stock { background: #ffe6e6; }
    </style>
</head>
<body>

<div class="header">
    <h1>🛍️ Fashion Store - Admin Panel</h1>
</div>

<div class="nav">
    <a href="<%= request.getContextPath() %>/dashboard">🏠 Dashboard</a>
    <a href="<%= request.getContextPath() %>/admin/category">📁 Categories</a>
    <a href="<%= request.getContextPath() %>/admin/product">📦 Products</a>
    <a href="<%= request.getContextPath() %>/admin/reports" class="active">📊 Reports</a>
    <a href="<%= request.getContextPath() %>/shop">🛍️ Shop</a>
    <a href="<%= request.getContextPath() %>/logout">🚪 Logout</a>
</div>

<div class="container">
    
    <h2>Reports</h2>
    
    <div class="report-nav">
        <a href="reports?type=stock">Stock Report</a>
        <a href="reports?type=visitors">Frequent Visitors (>5 visits)</a>
    </div>
    
    <% if ("stock".equals(reportType) && stockReport != null) { %>
        <h3>Stock Report</h3>
        <table>
            <tr>
                <th>Product ID</th>
                <th>Product Name</th>
                <th>Category</th>
                <th>Stock</th>
            </tr>
            <% for (Map<String, Object> row : stockReport) { 
                int stock = (Integer) row.get("stock");
            %>
                <tr class="<%= stock < 10 ? "low-stock" : "" %>">
                    <td><%= row.get("productId") %></td>
                    <td><%= row.get("productName") %></td>
                    <td><%= row.get("categoryName") %></td>
                    <td><%= stock %> <%= stock < 10 ? "⚠️ Low Stock" : "" %></td>
                </tr>
            <% } %>
        </table>
    <% } %>
    
    <% if ("visitors".equals(reportType) && visitorReport != null) { %>
        <h3>Frequent Visitors (More than 5 visits)</h3>
        <% if (visitorReport.isEmpty()) { %>
            <p style="background:white; padding:20px; border-radius:5px;">No frequent visitors found yet.</p>
        <% } else { %>
            <table>
                <tr>
                    <th>User ID</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Visit Count</th>
                </tr>
                <% for (Map<String, Object> row : visitorReport) { %>
                    <tr>
                        <td><%= row.get("userId") %></td>
                        <td><%= row.get("username") %></td>
                        <td><%= row.get("email") %></td>
                        <td><%= row.get("visitCount") %></td>
                    </tr>
                <% } %>
            </table>
        <% } %>
    <% } %>
    
    <% if (reportType == null) { %>
        <p style="background:white; padding:20px; border-radius:5px;">Please select a report type from above.</p>
    <% } %>

</div>

</body>
</html>
