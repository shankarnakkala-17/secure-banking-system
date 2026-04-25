<%@ page contentType="text/html;charset=UTF-8" import="com.banking.model.User,com.banking.dao.TransactionDAO,java.util.*" %>
<%
  User user=(User)session.getAttribute("user");
  if(user==null){response.sendRedirect("index.jsp");return;}
  String accNumber=(String)session.getAttribute("accountNumber");
  TransactionDAO dao = new TransactionDAO();
  List<Map<String,Object>> txns = dao.getHistory(accNumber);
%>
<!DOCTYPE html>
<html>
<head>
  <title>Transaction History</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:'Segoe UI',sans-serif; background:#f1f5f9; }
    nav { background:#0f172a; padding:16px 32px; display:flex; justify-content:space-between; }
    nav span { color:#fff; font-size:18px; font-weight:600; }
    nav a { color:#94a3b8; text-decoration:none; font-size:14px; margin-left:20px; }
    .container { max-width:900px; margin:40px auto; padding:0 20px; }
    h2 { color:#1e293b; margin-bottom:20px; font-size:22px; }
    table { width:100%; border-collapse:collapse; background:#fff; border-radius:14px; overflow:hidden; }
    th { background:#0f172a; color:#fff; padding:14px 18px; text-align:left; font-size:13px; }
    td { padding:13px 18px; font-size:13px; color:#334155; border-bottom:1px solid #f1f5f9; }
    .credit { color:#16a34a; font-weight:500; }
    .debit { color:#dc2626; font-weight:500; }
    .badge { padding:3px 10px; border-radius:20px; font-size:11px; font-weight:500; }
    .success { background:#dcfce7; color:#166534; }
    .empty { text-align:center; padding:40px; color:#64748b; }
  </style>
</head>
<body>
<nav>
  <span>🔐 SecureBank</span>
  <div>
    <a href="dashboard.jsp">Dashboard</a>
    <a href="transfer.jsp">Transfer</a>
    <a href="logout">Logout</a>
  </div>
</nav>
<div class="container">
  <h2>Transaction History</h2>
  <table>
    <tr>
      <th>Date</th>
      <th>From</th>
      <th>To</th>
      <th>Amount</th>
      <th>Type</th>
      <th>Status</th>
    </tr>
    <% if(txns.isEmpty()) { %>
      <tr><td colspan="6" class="empty">No transactions yet</td></tr>
    <% } else {
       for(Map<String,Object> t : txns) {
       boolean isSender = accNumber.equals(t.get("sender")); %>
    <tr>
      <td><%= t.get("date") %></td>
      <td><%= t.get("sender") %></td>
      <td><%= t.get("receiver") %></td>
      <td class="<%= isSender ? "debit" : "credit" %>">
        <%= isSender ? "-" : "+" %>₹<%= String.format("%.2f", t.get("amount")) %>
      </td>
      <td><%= isSender ? "Sent" : "Received" %></td>
      <td><span class="badge success"><%= t.get("status") %></span></td>
    </tr>
    <% } } %>
  </table>
</div>
</body>
</html>