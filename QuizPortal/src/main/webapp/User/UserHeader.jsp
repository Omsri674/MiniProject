<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="navbar">
    <div class="brand">Quiz Portal</div>
    <ul class="nav-links" id="nav-links">
        <li><a href="<%= request.getContextPath() %>/User/UserDashboard.jsp">Dashboard</a></li>
        <li><a href="<%= request.getContextPath() %>/User/LeaderBoard.jsp">Leaderboard</a></li>
        <li><a class="nav-cta" href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
    </ul>
</div>
