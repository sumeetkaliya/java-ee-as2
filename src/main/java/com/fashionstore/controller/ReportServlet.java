package com.fashionstore.controller;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import javax.sql.DataSource;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet(name = "ReportServlet", urlPatterns = {"/admin/reports"})
public class ReportServlet extends HttpServlet {

    @Resource(lookup = "jdbc/fashion_store")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String reportType = request.getParameter("type");
        
        if ("stock".equals(reportType)) {
            List<Map<String, Object>> stockReport = getStockReport();
            request.setAttribute("stockReport", stockReport);
            request.setAttribute("reportType", "stock");
        } else if ("visitors".equals(reportType)) {
            List<Map<String, Object>> visitorReport = getFrequentVisitors();
            request.setAttribute("visitorReport", visitorReport);
            request.setAttribute("reportType", "visitors");
        }
        
        request.getRequestDispatcher("/WEB-INF/views/admin/reports.jsp").forward(request, response);
    }

    private List<Map<String, Object>> getStockReport() {
        List<Map<String, Object>> report = new ArrayList<>();
        String sql = "SELECT p.product_id, p.product_name, p.stock, c.category_name " +
                     "FROM product_master p " +
                     "LEFT JOIN category_master c ON p.category_id = c.category_id " +
                     "ORDER BY p.stock ASC";
        
        try (Connection conn = dataSource.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("productId", rs.getInt("product_id"));
                row.put("productName", rs.getString("product_name"));
                row.put("stock", rs.getInt("stock"));
                row.put("categoryName", rs.getString("category_name"));
                report.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return report;
    }

    private List<Map<String, Object>> getFrequentVisitors() {
        List<Map<String, Object>> report = new ArrayList<>();
        String sql = "SELECT u.user_id, u.username, u.email, COUNT(DISTINCT s.session_id) as visit_count " +
                     "FROM user_master u " +
                     "LEFT JOIN order_master o ON u.user_id = o.user_id " +
                     "LEFT JOIN session_tracker s ON o.session_id = s.session_id " +
                     "GROUP BY u.user_id, u.username, u.email " +
                     "HAVING visit_count > 5 " +
                     "ORDER BY visit_count DESC";
        
        try (Connection conn = dataSource.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("userId", rs.getInt("user_id"));
                row.put("username", rs.getString("username"));
                row.put("email", rs.getString("email"));
                row.put("visitCount", rs.getInt("visit_count"));
                report.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return report;
    }
}
