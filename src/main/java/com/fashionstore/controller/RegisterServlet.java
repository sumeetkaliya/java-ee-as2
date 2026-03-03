/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.fashionstore.controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.fashionstore.dao.UserDAO;
import com.fashionstore.model.User;
import jakarta.annotation.Resource;
import jakarta.servlet.RequestDispatcher;
import javax.sql.DataSource;
import jakarta.servlet.*;
import java.text.SimpleDateFormat;

/**
 *
 * @author cordadev
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    @Resource(name = "jdbc/fashion_store")
    private DataSource dataSource;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/register.jsp");
        rd.forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {

            User user = new User();

            user.setUsername(request.getParameter("username"));
            user.setLoginId(request.getParameter("loginId"));
            user.setPassword(request.getParameter("password"));
            user.setPasswordQuestion(request.getParameter("question"));
            user.setPasswordAnswer(request.getParameter("answer"));
            user.setEmail(request.getParameter("email"));
            user.setPhone(request.getParameter("phone"));
            user.setAddress(request.getParameter("address"));
            user.setCity(request.getParameter("city"));
            user.setState(request.getParameter("state"));
            user.setCountry(request.getParameter("country"));
            user.setPin(request.getParameter("pin"));

            String birthdayStr = request.getParameter("birthday");
            if (birthdayStr != null && !birthdayStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                user.setBirthday(sdf.parse(birthdayStr));
            }

            UserDAO userDAO = new UserDAO(dataSource);

            // Check duplicate login
            if (userDAO.isLoginIdExists(user.getLoginId())) {
                request.setAttribute("error", "Login ID already exists!");
                request.getRequestDispatcher("/WEB-INF/views/register.jsp")
                        .forward(request, response);
                return;
            }

            boolean success = userDAO.registerUser(user);

            if (success) {
                request.setAttribute("message", "Registration Successful!");
            } else {
                request.setAttribute("error", "Registration Failed!");
            }

            request.getRequestDispatcher("/WEB-INF/views/register.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong!");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp")
                    .forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
