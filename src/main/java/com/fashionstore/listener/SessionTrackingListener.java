package com.fashionstore.listener;

import jakarta.annotation.Resource;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import javax.sql.DataSource;
import java.sql.*;

@WebListener
public class SessionTrackingListener implements HttpSessionListener {

    @Resource(lookup = "jdbc/fashion_store")
    private DataSource dataSource;

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        String sessionId = se.getSession().getId();
        
        try {
            if (dataSource == null) {
                javax.naming.InitialContext ctx = new javax.naming.InitialContext();
                dataSource = (DataSource) ctx.lookup("java:comp/env/jdbc/fashion_store");
            }
            
            String sql = "INSERT INTO session_tracker (session_id, created_at) VALUES (?, NOW())";
            try (Connection conn = dataSource.getConnection(); 
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, sessionId);
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        // Optional: Update session end time
    }
}
