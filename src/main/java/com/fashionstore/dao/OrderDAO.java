package com.fashionstore.dao;

import com.fashionstore.model.Order;
import com.fashionstore.model.OrderDetail;
import jakarta.annotation.Resource;
import jakarta.enterprise.context.ApplicationScoped;
import javax.sql.DataSource;
import java.sql.*;
import java.util.*;

@ApplicationScoped
public class OrderDAO {

    @Resource(lookup = "jdbc/fashion_store")
    private DataSource dataSource;

    public int createOrder(Order order, List<OrderDetail> orderDetails) {
        String orderSql = "INSERT INTO order_master (order_datetime, session_id, payment_mode, tax, total_amount, order_status, user_id) VALUES (?, ?, ?, ?, ?, ?, ?)";
        String detailSql = "INSERT INTO order_details (order_id, product_id, product_price, discount, quantity) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = dataSource.getConnection()) {
            conn.setAutoCommit(false);
            
            try (PreparedStatement ps = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setTimestamp(1, new Timestamp(order.getOrderDatetime().getTime()));
                ps.setString(2, order.getSessionId());
                ps.setString(3, order.getPaymentMode());
                ps.setDouble(4, order.getTax());
                ps.setDouble(5, order.getTotalAmount());
                ps.setString(6, order.getOrderStatus());
                ps.setInt(7, order.getUserId());
                ps.executeUpdate();
                
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    int orderId = rs.getInt(1);
                    
                    try (PreparedStatement detailPs = conn.prepareStatement(detailSql)) {
                        for (OrderDetail detail : orderDetails) {
                            detailPs.setInt(1, orderId);
                            detailPs.setInt(2, detail.getProductId());
                            detailPs.setDouble(3, detail.getProductPrice());
                            detailPs.setDouble(4, detail.getDiscount());
                            detailPs.setInt(5, detail.getQuantity());
                            detailPs.addBatch();
                        }
                        detailPs.executeBatch();
                    }
                    
                    conn.commit();
                    return orderId;
                }
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM order_master WHERE user_id = ? ORDER BY order_datetime DESC";
        try (Connection conn = dataSource.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setOrderDatetime(rs.getTimestamp("order_datetime"));
                o.setSessionId(rs.getString("session_id"));
                o.setPaymentMode(rs.getString("payment_mode"));
                o.setTax(rs.getDouble("tax"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setOrderStatus(rs.getString("order_status"));
                o.setUserId(rs.getInt("user_id"));
                list.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
