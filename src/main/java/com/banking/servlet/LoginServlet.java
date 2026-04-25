package com.banking.servlet;

import com.banking.dao.UserDAO;
import com.banking.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            String accNumber = dao.getAccountNumber(user.getId());
            session.setAttribute("accountNumber", accNumber);

            res.sendRedirect("dashboard.jsp");
        } else {
            res.sendRedirect("index.jsp?error=invalid");
        }
    }
}
