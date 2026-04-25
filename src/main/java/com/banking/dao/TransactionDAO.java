package com.banking.dao;

import com.banking.util.DBConnection;

import java.sql.*;
import java.util.*;

public class TransactionDAO {

    public boolean transferFunds(String senderAcc, String receiverAcc, double amount) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            double balance = getBalance(senderAcc, conn);
            if (balance < amount) return false;

            updateBalance(senderAcc, -amount, conn);
            updateBalance(receiverAcc, amount, conn);
            logTransaction(senderAcc, receiverAcc, amount, conn);

            conn.commit();
            return true;

        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (Exception ex) {}
            }
            e.printStackTrace();
            return false;
        }
    }

    private double getBalance(String accNumber, Connection conn) throws SQLException {
        String sql = "SELECT balance FROM accounts WHERE account_number = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, accNumber);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) return rs.getDouble("balance");
        return 0;
    }

    private void updateBalance(String accNumber, double amount, Connection conn) throws SQLException {
        String sql = "UPDATE accounts SET balance = balance + ? WHERE account_number = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setDouble(1, amount);
        ps.setString(2, accNumber);
        ps.executeUpdate();
    }

    private void logTransaction(String sender, String receiver, double amount, Connection conn) throws SQLException {
        String sql = "INSERT INTO transactions (sender_account, receiver_account, amount, status) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, sender);
        ps.setString(2, receiver);
        ps.setDouble(3, amount);
        ps.setString(4, "SUCCESS");
        ps.executeUpdate();
    }

    public List<Map<String, Object>> getHistory(String accNumber) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM transactions WHERE sender_account = ? OR receiver_account = ? ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, accNumber);
            ps.setString(2, accNumber);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("sender", rs.getString("sender_account"));
                row.put("receiver", rs.getString("receiver_account"));
                row.put("amount", rs.getDouble("amount"));
                row.put("status", rs.getString("status"));
                row.put("date", rs.getTimestamp("created_at"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
