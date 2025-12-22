<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>

<div class="navbar">
    <div class="brand">Quiz Portal Admin</div>
    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/User/User.jsp" >User Login</a>
    </div>
</div>

<main class="layout-wide">

<br><br>
  <div class="split">
    <div class="card">
      <div class="card-header">
        <h2 class="card-title">Welcome Back</h2>
        <span class="muted">Sign in to manage quizzes</span>
      </div>

      <% 
        String error = (String) request.getAttribute("error");
        if(error != null) {
      %>
        <div class="card" style="background: rgba(239,68,68,0.12); border-color: #fecdd3;"> <%= error %> </div>
      <% } %>

      <form action="<%=request.getContextPath()%>/Admin/AdminLoginServlet" method="post" class="form">
          <label class="label" for="username">Username</label>
          <input class="input" type="text" id="email" name="username" placeholder="Enter your username" required>

          <label class="label" for="password">Password</label>
          <input class="input" type="password" id="password" name="password" placeholder="Enter your password" required>

          <button class="btn btn-primary" type="submit">Login</button>
      </form>
    </div>

    
  </div>
</main>

</body>
</html>
