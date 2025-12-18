<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.quiz.model.Admin, com.quiz.util.DBConnection" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Leaderboard</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>

<div class="navbar">
    <div class="brand">Leaderboard</div>
    <div class="nav-links">
        <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
        <a class="nav-cta" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
    </div>
</div>

<main class="layout-wide">
  <div class="card-header" style="margin-bottom:12px;">
    <h2 class="card-title">Top Scores</h2>
    <span class="muted">Across all quizzes</span>
  </div>

  <table class="table">
    <thead>
      <tr><th>Rank</th><th>User</th><th>Quiz</th><th>Score</th></tr>
    </thead>
    <tbody>
    <%
      int rank = 1;
      String loadError = null;
      try (Connection conn = DBConnection.getConnection()) {
          String sql = "SELECT u.username, q.quiz_name, r.score FROM result r " +
                       "JOIN user u ON r.user_id=u.id JOIN quiz q ON r.quiz_id=q.id " +
                       "ORDER BY r.score DESC";
          PreparedStatement ps = conn.prepareStatement(sql);
          ResultSet rs = ps.executeQuery();
          boolean hasRows = false;
          while (rs.next()) {
              hasRows = true;
    %>
      <tr>
        <td><%= rank++ %></td>
        <td><%= rs.getString("username") %></td>
        <td><%= rs.getString("quiz_name") %></td>
        <td><%= rs.getInt("score") %></td>
      </tr>
    <%
          }
          if(!hasRows) {
    %>
      <tr><td colspan="4" class="muted">No scores yet.</td></tr>
    <%
          }
      } catch(Exception e) {
          loadError = "Could not load leaderboard. Check database connection.";
          getServletContext().log("Leaderboard load error", e);
      }
      if(loadError != null) {
    %>
      <tr><td colspan="4" class="muted"><%= loadError %></td></tr>
    <%
      }
    %>
    </tbody>
  </table>

  <div style="text-align:center; margin-top:10px;">
      <a class="btn btn-secondary" href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Back to Dashboard</a>
  </div>
</main>

</body>
</html>
