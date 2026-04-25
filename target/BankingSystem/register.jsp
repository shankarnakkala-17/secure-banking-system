<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>SecureBank — Register</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family: 'Segoe UI', sans-serif; background:#0f172a;
           display:flex; align-items:center; justify-content:center; height:100vh; }
    .card { background:#fff; padding:40px; border-radius:16px; width:380px; }
    h2 { color:#1e293b; margin-bottom:6px; }
    p.sub { color:#64748b; font-size:14px; margin-bottom:28px; }
    input { width:100%; padding:12px 14px; border:1px solid #e2e8f0;
            border-radius:8px; margin-bottom:16px; font-size:14px; }
    button { width:100%; padding:13px; background:#1a56db; color:#fff;
             border:none; border-radius:8px; font-size:15px; cursor:pointer; }
    .err { color:red; font-size:13px; margin-bottom:12px; }
    a { color:#1a56db; font-size:13px; display:block; margin-top:16px; text-align:center; }
  </style>
</head>
<body>
<div class="card">
  <h2>Create Account</h2>
  <p class="sub">Join SecureBank today</p>
  <% if("exists".equals(request.getParameter("error"))) { %>
    <p class="err">✗ Email already registered.</p>
  <% } %>
  <form action="register" method="post">
    <input type="text" name="fullName" placeholder="Full Name" required />
    <input type="email" name="email" placeholder="Email address" required />
    <input type="password" name="password" placeholder="Create password" required />
    <button type="submit">Create Account</button>
  </form>
  <a href="index.jsp">Already have an account? Login</a>
</div>
</body>
</html>