package com.banking.servlet;

import com.banking.dao.TransactionDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/transfer")
public class TransferServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("index.jsp");
            return;
        }

        String senderAcc = (String) session.getAttribute("accountNumber");
        String receiverAcc = req.getParameter("receiverAccount");
        double amount = Double.parseDouble(req.getParameter("amount"));

        TransactionDAO dao = new TransactionDAO();
        boolean success = dao.transferFunds(senderAcc, receiverAcc, amount);

        if (success) {
            res.sendRedirect("history.jsp?msg=success");
        } else {
            res.sendRedirect("transfer.jsp?error=failed");
        }
    }
}
