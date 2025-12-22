<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Portal</title>

    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=10" />
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

    <style>

        .login-box {
            max-width: 420px;
            margin: 40px auto;
            background: #ffffff;
            padding: 20px;
            border: 1px solid var(--border);
            border-radius: 6px;
        }

        .login-title {
            text-align: center;
            margin-bottom: 5px;
            color: #2a55a0;
        }

        .login-subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 18px;
            font-size: 0.95rem;
        }

        .logo-icon {
            font-size: 65px;
            display: block;
            margin: 0 auto 6px auto;
            color: var(--primary);
        }

        .message-error {
            margin-top: 10px;
            background: rgba(239,68,68,0.12);
            border: 1px solid #fecdd3;
            padding: 9px;
            border-radius: 5px;
            text-align: center;
            color: #b91c1c;
            font-size: 0.9rem;
        }

        .btn-block {
            width: 100%;
        }

    </style>
</head>

<body>

<!-- NAVBAR stays -->
<div class="navbar">
    <div class="brand">Quiz Portal Admin</div>
    <ul class="nav-links" id="nav-links">
        <li><a href="<%= request.getContextPath() %>/User/User.jsp">User Login</a></li>
    </ul>
</div>


<!-- Centered form box -->
<div class="login-box">

    <!-- Icon -->
    <span class="material-icons logo-icon">admin_panel_settings</span>

    <!-- Titles -->
    <h2 class="login-title">Admin Access</h2>
    <div class="login-subtitle">
        Sign in to manage quizzes
    </div>

    <!-- error -->
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
    <div class="message-error">
        <%= error %>
    </div>
    <% } %>

    <form action="<%=request.getContextPath()%>/Admin/AdminLoginServlet"
          method="post">

        <label class="label">Username</label>
        <input class="input" type="text" name="username"
               placeholder="Enter username" required>

        <label class="label">Password</label>
        <input class="input" type="password" name="password"
               placeholder="Enter password" required>

        <button class="btn btn-primary btn-block" type="submit">
            Login
        </button>

    </form>
</div>

</body>
</html>
