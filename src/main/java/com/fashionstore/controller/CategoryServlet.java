/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.fashionstore.controller;

import com.fashionstore.dao.CategoryDAO;
import com.fashionstore.model.Category;
import jakarta.inject.Inject;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 * @author cordadev
 */
@WebServlet(name = "CategoryServlet", urlPatterns = {"/admin/category"})

public class CategoryServlet extends HttpServlet {

    @Inject
    private CategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        
        String action = request.getParameter("action");

if ("delete".equals(action)) {
    int id = Integer.parseInt(request.getParameter("id"));
    categoryDAO.deleteCategory(id);
    response.sendRedirect(request.getContextPath() + "/admin/category");
    return;
}
        
        
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/WEB-INF/views/admin/category.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("categoryName");
        String parentId = request.getParameter("parentCategoryId");

      Integer parent = null;

if (parentId != null && !parentId.trim().isEmpty() && !parentId.equals("0")) {
    parent = Integer.parseInt(parentId);
}

        Category category = new Category();
        category.setCategoryName(name);
        category.setParentCategoryId(parent);
System.out.println("Raw parentId value: [" + parentId + "]");
        categoryDAO.addCategory(category);

        response.sendRedirect(request.getContextPath() + "/admin/category");
        System.out.println(categoryDAO);
    }
}
