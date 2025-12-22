<%@ page import="java.util.List, java.util.ArrayList, java.util.Collections, com.quiz.model.Quiz, com.quiz.model.Question, com.quiz.dao.QuizDAO" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    int currentPage = 1;
    int recordsPerPage = 5;
    if(request.getParameter("currentPage") != null) {
        try { currentPage = Integer.parseInt(request.getParameter("currentPage")); } catch(Exception ignore) {}
    }

    int offset = (currentPage - 1) * recordsPerPage;

    String loadError = null;
    QuizDAO dao = new QuizDAO();
    int totalRecords = 0;
    int totalPages = 0;
    List<Quiz> quizzes = Collections.emptyList();
    try {
        totalRecords = dao.getTotalQuizCount();
        totalPages = (int)Math.ceil(totalRecords * 1.0 / recordsPerPage);
        quizzes = dao.getQuizzesWithQuestions(offset, recordsPerPage);
    } catch(Exception ex) {
        loadError = "Could not load quizzes. Check database connection and tables.";
        ex.printStackTrace();
    }

    int prevPage = currentPage - 1;
    int nextPage = currentPage + 1;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Quizzes</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>

<div class="navbar">
    <div class="brand">Quiz List</div>
    <div class="nav-links">
        <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
        <a class="nav-cta" href="<%=request.getContextPath()%>/Admin/createQuiz.jsp">New Quiz</a>
    </div>
</div>

<main class="layout-wide">

<div class="card-header" style="margin-bottom:10px;">
    <h2 class="card-title">All Quizzes</h2>
    <span class="muted">Paginated list with inline questions</span>
</div>

<% if(loadError != null) { %>
    <div class="card" style="background: rgba(239,68,68,0.12); border-color:#fecdd3; margin-bottom:12px;"> <%= loadError %> </div>
<% } %>

<% if(quizzes != null && !quizzes.isEmpty()) { %>
<table class="table">
    <thead>
        <tr>
            <th>#</th>
            <th>Quiz Name</th>
            <th>Category</th>
            <th>Questions (first 5)</th>
        </tr>
    </thead>
    <tbody>
    <%
        int count = offset + 1;
        for(Quiz quiz : quizzes) {
            if (quiz == null) continue;
            List<Question> allQuestions = quiz.getQuestions() != null ? quiz.getQuestions() : new ArrayList<Question>();
            int showCount = Math.min(5, allQuestions.size());
    %>
        <tr>
            <td><%= count++ %></td>
            <td><%= quiz.getQuizName() %></td>
            <td><span class="badge"><%= quiz.getCategory() %></span></td>
            <td>
              <ol style="margin:0; padding-left:18px;">
              <% for(int i=0; i<showCount; i++) { Question q = allQuestions.get(i); %>
                  <li><%= q.getQuestionText() %></li>
              <% } %>
              <% if(allQuestions.size() == 0) { %>
                  <li class="muted">No questions linked</li>
              <% } else if(allQuestions.size() > showCount) { %>
                  <li class="muted">...and <%= allQuestions.size() - showCount %> more</li>
              <% } %>
              </ol>
            </td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>

<div class="pager" style="margin-top:12px; text-align:center;">
    <% if(prevPage >= 1) { %>
        <a class="btn btn-secondary" href="quizList.jsp?currentPage=<%=prevPage%>">« Previous</a>
    <% } else { %>
        <span class="muted">« Previous</span>
    <% } %>

    <span style="margin:0 8px;">Page <%= Math.max(1, currentPage) %> of <%= Math.max(1, Math.max(totalPages, 1)) %></span>

    <% if(nextPage <= totalPages) { %>
        <a class="btn btn-secondary" href="quizList.jsp?currentPage=<%=nextPage%>">Next »</a>
    <% } else { %>
        <span class="muted">Next »</span>
    <% } %>
</div>
<% } else { %>
  <div class="card" style="margin-top:10px;">No quizzes available.</div>
<% } %>

</main>

</body>
</html>
