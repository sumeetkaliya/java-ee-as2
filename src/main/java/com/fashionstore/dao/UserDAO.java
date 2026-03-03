/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fashionstore.dao;

import com.fashionstore.model.User;
import java.sql.*;
import javax.sql.DataSource;

/**
 *
 * @author cordadev
 */
public class UserDAO {

    private DataSource dataSource; // injected from servlet 

    public UserDAO(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    // register user 
    public boolean registerUser(User user) {

        String sql = "INSERT INTO user_master "
                + "(username, login_id, password, password_question, password_answer, "
                + "email, phone, address, city, state, country, pin, birthday, role) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = dataSource.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getLoginId());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getPasswordQuestion());
            ps.setString(5, user.getPasswordAnswer());
            ps.setString(6, user.getEmail());
            ps.setString(7, user.getPhone());
            ps.setString(8, user.getAddress());
            ps.setString(9, user.getCity());
            ps.setString(10, user.getState());
            ps.setString(11, user.getCountry());
            ps.setString(12, user.getPin());

            if (user.getBirthday() != null) {
                ps.setDate(13, new java.sql.Date(user.getBirthday().getTime()));
            } else {
                ps.setDate(13, null);
            }

            ps.setString(14, "CUSTOMER");

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

    }

    // 2️⃣ Check if Login ID already exists
    public boolean isLoginIdExists(String loginId) {

        String sql = "SELECT user_id FROM user_master WHERE login_id = ?";

        try (Connection con = dataSource.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, loginId);

            ResultSet rs = ps.executeQuery();

            return rs.next(); // if record found, return true

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    
    public User authenticateUser(String loginId, String password) {

    String sql = "SELECT * FROM user_master WHERE login_id = ? AND password = ?";

    try (Connection con = dataSource.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, loginId);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            User user = new User();
            user.setUserId(rs.getInt("user_id"));
            user.setUsername(rs.getString("username"));
            user.setLoginId(rs.getString("login_id"));
            user.setEmail(rs.getString("email"));
            user.setRole(rs.getString("role"));

            return user;
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return null;
}
    
    
    

}
