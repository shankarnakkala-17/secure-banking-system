<%@ page contentType="text/html;charset=UTF-8" import="com.banking.model.User,java.sql.*,com.banking.util.DBConnection" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null) { response.sendRedirect("index.jsp"); return; }
  String accNumber = (String) session.getAttribute("accountNumber");
  double balance = 0;
  try (Connection conn = DBConnection.getConnection();
       PreparedStatement ps = conn.prepareStatement("SELECT balance FROM accounts WHERE account_number=?")) {
    ps.setString(1, accNumber);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) balance = rs.getDouble("balance");
  } catch(Exception e){}
%>
<!DOCTYPE html>
<html>
<head>
  <title>Dashboard</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:'Segoe UI',sans-serif; background:#f1f5f9; }
    nav { background:#0f172a; padding:16px 32px; display:flex;
          justify-content:space-between; align-items:center; }
    nav span { color:#fff; font-size:18px; font-weight:600; }
    nav a { color:#94a3b8; text-decoration:none; font-size:14px; margin-left:20px; }
    .container { max-width:900px; margin:40px auto; padding:0 20px; }
    .welcome { font-size:24px; font-weight:600; color:#1e293b; margin-bottom:24px; }
    .cards { display:grid; grid-template-columns:1fr 1fr; gap:20px; margin-bottom:30px; }
    .card { background:#fff; border-radius:14px; padding:28px; }
    .card-label { font-size:13px; color:#64748b; margin-bottom:8px; }
    .card-value { font-size:28px; font-weight:700; color:#1e293b; }
    .card-sub { font-size:12px; color:#94a3b8; margin-top:4px; }
    .actions { display:flex; gap:14px; }
    .btn { padding:13px 28px; border-radius:10px; font-size:14px;
           font-weight:500; text-decoration:none; border:none; cursor:pointer; }
    .btn-primary { background:#1a56db; color:#fff; }
    .btn-secondary { background:#f1f5f9; color:#334155; }
  </style>
</head>
<body>
<nav>
  <span>🔐 SecureBank</span>
  <div>
    <a href="transfer.jsp">Transfer</a>
    <a href="history.jsp">History</a>
    <a href="logout">Logout</a>
  </div>
</nav>
<div class="container">
  <p class="welcome">Welcome back, <%= user.getFullName() %> 👋</p>
  <div class="cards">
    <div class="card">
      <div class="card-label">Current Balance</div>
      <div class="card-value">₹<%= String.format("%.2f", balance) %></div>
      <div class="card-sub">Available to transfer</div>
    </div>
    <div class="card">
      <div class="card-label">Account Number</div>
      <div class="card-value" style="font-size:18px"><%= accNumber %></div>
      <div class="card-sub">Share to receive money</div>
    </div>
  </div>
  <div class="actions">
    <a href="transfer.jsp" class="btn btn-primary">Send Money</a>
    <a href="history.jsp" class="btn btn-secondary">View History</a>
  </div>
</div>
</body>
</html>