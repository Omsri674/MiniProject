<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Portal</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=10" />
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
    /* Page-specific styling */
    .login-banner {
        width: 100%;
        height: 200px;
        background-image: url('https://i.pinimg.com/736x/de/ab/92/deab9214d270463ab0289f5f5a9d20d0.jpg');
        background-repeat: no-repeat;
        background-position: center;
        background-size: contain;
        background-color: #1bbc9a;
        border-bottom: 2px solid #ccc;
    }

    .login-box {
        max-width: 420px;
        margin: 30px auto;
        background: #ffffff;
        padding: 20px;
        border: 1px solid #d7d7d7;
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

    .action-row {
        display: flex;
        gap: 10px;
        justify-content: center;
        flex-wrap: wrap;
        margin-top: 10px;
    }

    .message {
        text-align: center;
        margin-top: 12px;
        color: #555;
    }
</style>

</head>
<body>

<jsp:include page="UserHeader.jsp" />

<div class="login-box">

    
    <span class="material-icons logo-icon">person</span>

    <h2 class="login-title">User Access</h2>
    <div class="login-subtitle">
        Register or sign in to continue
    </div>

    <form action="<%=request.getContextPath()%>/user" method="post">

        <label class="label">Username</label>
        <input class="input" type="text" name="username" required>

        <label class="label">Password</label>
        <input class="input" type="password" name="password" required>

        <div class="action-row">
            <button class="btn btn-primary" type="submit"
                    name="action" value="Register">
                Register
            </button>

            <button class="btn btn-secondary" type="submit"
                    name="action" value="Login">
                Login
            </button>
        </div>
    </form>

    <% 
        String message = request.getParameter("msg");
        if (message != null) { 
    %>
        <div class="message"><%= message %></div>
    <% } %>

</div>

</body>
</html>
