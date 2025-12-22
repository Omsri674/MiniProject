<%@ page import="java.sql.* , com.quiz.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>
<jsp:include page="UserHeader.jsp" />

<main class="layout-wide">
<br>
<br>
  <div class="card-header" style="margin:20px;">
    <h1 class="card-title">Welcome, <%= session.getAttribute("username") %> <br><br>
    Choose a quiz and start
    </h1>
  </div>

  <table class="table">
    <tr><th>ID</th><th>Quiz Name</th><th>Category</th><th>Action</th></tr>
    <%
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM quiz");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
    %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><span class="badge"><%= rs.getString("category") %></span></td>
        <td>
            <a class="btn btn-primary" href="../attemptQuiz?quizId=<%= rs.getInt("id") %>">Attempt Quiz</a>
        </td>
    </tr>
    <% } } catch(Exception e){ out.println("Error: "+e.getMessage()); } %>
  </table>
</main>

</body>
</html>
