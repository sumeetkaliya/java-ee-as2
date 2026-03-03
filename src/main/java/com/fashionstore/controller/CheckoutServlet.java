package com.fashionstore.controller;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.model.*;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    @Inject
    private OrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        User user = (User) session.getAttribute("loggedUser");
        
        if (cart == null || cart.isEmpty() || user == null) {
            response.sendRedirect(request.getContextPath() + "/shop");
            return;
        }
        
        String paymentMode = request.getParameter("paymentMode");
        
        double subtotal = 0;
        for (CartItem item : cart.values()) {
            subtotal += item.getSubtotal();
        }
        
        double tax = subtotal * 0.18; // 18% tax
        double total = subtotal + tax;
        
        Order order = new Order();
        order.setOrderDatetime(new Date());
        order.setSessionId(session.getId());
        order.setPaymentMode(paymentMode);
        order.setTax(tax);
        order.setTotalAmount(total);
        order.setOrderStatus("PENDING");
        order.setUserId(user.getUserId());
        
        List<OrderDetail> orderDetails = new ArrayList<>();
        for (CartItem item : cart.values()) {
            OrderDetail detail = new OrderDetail();
            detail.setProductId(item.getProduct().getProductId());
            detail.setProductPrice(item.getProduct().getPrice());
            detail.setDiscount(item.getProduct().getDiscount());
            detail.setQuantity(item.getQuantity());
            orderDetails.add(detail);
        }
        
        int orderId = orderDAO.createOrder(order, orderDetails);
        
        if (orderId > 0) {
            cart.clear();
            request.setAttribute("orderId", orderId);
            request.setAttribute("message", "Order placed successfully!");
            request.getRequestDispatcher("/WEB-INF/views/order-success.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to place order");
            request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
        }
    }
}
