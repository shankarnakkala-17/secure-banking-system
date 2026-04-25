package com.banking.servlet;

import com.banking.dao.UserDAO;
import com.banking.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = new User();
        user.setFullName(name);
        user.setEmail(email);
        user.setPassword(password);

        UserDAO dao = new UserDAO();
        boolean success = dao.registerUser(user);

        if (success) {
            res.sendRedirect("index.jsp?msg=registered");
        } else {
            res.sendRedirect("register.jsp?error=exists");
        }
    }
}