package com.fashionstore.controller;

import com.fashionstore.dao.CategoryDAO;
import com.fashionstore.dao.ProductDAO;
import com.fashionstore.model.Category;
import com.fashionstore.model.Product;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductServlet", urlPatterns = {"/admin/product"})
public class ProductServlet extends HttpServlet {

    @Inject
    private ProductDAO productDAO;
    
    @Inject
    private CategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            productDAO.deleteProduct(id);
            response.sendRedirect(request.getContextPath() + "/admin/product");
            return;
        }
        
        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product product = productDAO.getProductById(id);
            request.setAttribute("product", product);
        }
        
        List<Product> products = productDAO.getAllProducts();
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        
        request.getRequestDispatcher("/WEB-INF/views/admin/product.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String productId = request.getParameter("productId");
        String productName = request.getParameter("productName");
        double price = Double.parseDouble(request.getParameter("price"));
        String unit = request.getParameter("unit");
        double discount = Double.parseDouble(request.getParameter("discount"));
        String image = request.getParameter("image");
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        
        Product product = new Product();
        product.setProductName(productName);
        product.setPrice(price);
        product.setUnit(unit);
        product.setDiscount(discount);
        product.setImage(image);
        product.setCategoryId(categoryId);
        product.setStock(stock);
        
        if (productId != null && !productId.isEmpty()) {
            product.setProductId(Integer.parseInt(productId));
            productDAO.updateProduct(product);
        } else {
            productDAO.addProduct(product);
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/product");
    }
}
