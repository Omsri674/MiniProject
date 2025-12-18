<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.dao.QuizDAO" %>
<%
    QuizDAO dao = new QuizDAO();
    List<String> categories = dao.getAllCategories();
%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Quiz</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>
<div class="navbar">
  <div class="brand">Quiz Builder</div>
  <div class="nav-links">
    <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
    <a class="nav-cta" href="<%=request.getContextPath()%>/Admin/quizList.jsp">Quiz List</a>
  </div>
</div>

<main class="layout-wide">
  <div class="card" style="max-width:520px; margin:auto;">
    <div class="card-header">
      <h2 class="card-title">Create New Quiz</h2>
      <span class="muted">Title and category are required</span>
    </div>

    <form action="../CreateQuizServlet" method="post" class="form">
        <label class="label" for="title">Quiz Title</label>
        <input class="input" type="text" id="title" name="title" placeholder="Enter quiz title" required>
        
        <label class="label" for="category">Category</label>
        <select class="input" id="category" name="category" required>
            <option value="" disabled selected>--- Select Category ---</option>
            <%
                for(String cat : categories) {
            %>
                <option value="<%=cat%>"><%=cat%></option>
            <%
                }
            %>
        </select>

        <button class="btn btn-primary" type="submit">Create Quiz</button>
    </form>
  </div>
</main>
</body>
</html>