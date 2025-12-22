<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- We import the List and Question classes to use them in our Java code --%>
<%@ page import="java.util.List, com.quiz.model.Question" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Question List</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>

<div class="navbar">
    <div class="brand">Questions</div>
    <div class="nav-links">
        <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
        <a href="<%=request.getContextPath()%>/Admin/AddQuestion.jsp">Add Question</a>
        <a class="nav-cta" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
    </div>
</div>

<main class="layout-wide">
    <div class="card-header" style="margin-bottom:10px;">
        <h2 class="card-title">All Questions</h2>
        <span class="muted">Question bank overview</span>
    </div>

     <% List<Question> questionList = (List<Question>) request.getAttribute("questionList");
         String loadError = (String) request.getAttribute("loadError"); %>
    <% if(loadError != null) { %>
        <div class="card" style="background: rgba(239,68,68,0.12); border-color:#fecdd3; margin-bottom:12px;"> <%= loadError %> </div>
    <% } %>

    <table class="table">
        <thead>
            <tr>
                <th>Category</th>
                <th>Question Text</th>
                <th>Option A</th>
                <th>Option B</th>
                <th>Option C</th>
                <th>Option D</th>
                <th>Correct Option</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (questionList != null && !questionList.isEmpty()) {
                    for (Question q : questionList) {
            %>
                <tr>
                    <td><%= q.getCategory() %></td>
                    <td><%= q.getQuestionText() %></td>
                    <td><%= q.getOptionA() %></td>
                    <td><%= q.getOptionB() %></td>
                    <td><%= q.getOptionC() %></td>
                    <td><%= q.getOptionD() %></td>
                    <td><%= q.getCorrectOption() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" class="muted">No questions available.</td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>
</main>

</body>
</html>