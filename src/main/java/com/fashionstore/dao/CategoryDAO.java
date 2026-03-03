/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fashionstore.dao;

/**
 *
 * @author cordadev
 */
import com.fashionstore.model.Category;

import jakarta.annotation.Resource;

import jakarta.enterprise.context.ApplicationScoped;
import javax.sql.DataSource;

import java.sql.*;
import java.util.*;

@ApplicationScoped
public class CategoryDAO {

    @Resource(lookup = "jdbc/fashion_store")
    private DataSource dataSource;

    public boolean addCategory(Category category) {

        String sql = "INSERT INTO category_master (category_name, parent_category_id) VALUES (?, ?)";

        try (Connection conn = dataSource.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, category.getCategoryName());

            if (category.getParentCategoryId() == null) {
                ps.setNull(2, Types.INTEGER);
            } else {
                ps.setInt(2, category.getParentCategoryId());
            }

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Category> getAllCategories() {

        List<Category> list = new ArrayList<>();

        String sql = "SELECT * FROM category_master";

        try (Connection conn = dataSource.getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Category c = new Category(
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        (Integer) rs.getObject("parent_category_id")
                );
                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public void deleteCategory(int id) {
        String sql = "DELETE FROM category_master WHERE category_id = ?";

        try (Connection conn = dataSource.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
