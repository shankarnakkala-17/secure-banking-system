<%@ page contentType="text/html;charset=UTF-8" import="com.banking.model.User" %>
<% User user=(User)session.getAttribute("user"); if(user==null){response.sendRedirect("index.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
  <title>Transfer Funds</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:'Segoe UI',sans-serif; background:#f1f5f9; }
    nav { background:#0f172a; padding:16px 32px; display:flex; justify-content:space-between; align-items:center; }
    nav span { color:#fff; font-size:18px; font-weight:600; }
    nav a { color:#94a3b8; text-decoration:none; font-size:14px; margin-left:20px; }
    .container { max-width:500px; margin:60px auto; }
    .card { background:#fff; border-radius:14px; padding:36px; }
    h2 { color:#1e293b; margin-bottom:6px; }
    p.sub { color:#64748b; font-size:14px; margin-bottom:28px; }
    label { font-size:13px; color:#475569; display:block; margin-bottom:6px; }
    input { width:100%; padding:12px 14px; border:1px solid #e2e8f0;
            border-radius:8px; margin-bottom:20px; font-size:14px; }
    button { width:100%; padding:13px; background:#1a56db; color:#fff;
             border:none; border-radius:8px; font-size:15px; cursor:pointer; }
    .err { color:red; font-size:13px; margin-bottom:14px; }
    .suc { color:green; font-size:13px; margin-bottom:14px; }
  </style>
</head>
<body>
<nav>
  <span>🔐 SecureBank</span>
  <div>
    <a href="dashboard.jsp">Dashboard</a>
    <a href="history.jsp">History</a>
    <a href="logout">Logout</a>
  </div>
</nav>
<div class="container">
  <div class="card">
    <h2>Transfer Funds</h2>
    <p class="sub">Send money securely to any account</p>
    <% if("failed".equals(request.getParameter("error"))) { %>
      <p class="err">✗ Transfer failed. Check account number or insufficient balance.</p>
    <% } %>
    <form action="transfer" method="post">
      <label>Receiver's Account Number</label>
      <input type="text" name="receiverAccount" placeholder="e.g. ACC1234567890" required />
      <label>Amount (₹)</label>
      <input type="number" name="amount" min="1" step="0.01" placeholder="Enter amount" required />
      <button type="submit">Transfer Now</button>
    </form>
  </div>
</div>
</body>
</html>