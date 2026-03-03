package com.fashionstore.controller;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Product;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Inject
    private ProductDAO productDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }
        
        if ("add".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            
            Product product = productDAO.getProductById(productId);
            if (product != null) {
                if (cart.containsKey(productId)) {
                    CartItem item = cart.get(productId);
                    item.setQuantity(item.getQuantity() + quantity);
                } else {
                    cart.put(productId, new CartItem(product, quantity));
                }
            }
            response.sendRedirect(request.getContextPath() + "/shop");
            
        } else if ("update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            
            if (cart.containsKey(productId)) {
                if (quantity > 0) {
                    cart.get(productId).setQuantity(quantity);
                } else {
                    cart.remove(productId);
                }
            }
            response.sendRedirect(request.getContextPath() + "/cart");
            
        } else if ("remove".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cart.remove(productId);
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}
