<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.quiz.model.Admin" %>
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
<title>Admin Dashboard</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=12" />

<style>
    /* Admin dashboard banner */
    .admin-dashboard-banner {
        width: 100%;
        height: 170px;
        background-image: url('https://cdn.pixabay.com/photo/2016/11/29/09/32/business-1866987_1280.jpg');
        background-repeat: no-repeat;
        background-position: center;
        background-size: contain;
        background-color: #f2f2f2;
        border-bottom: 2px solid #ccc;
    }

    .welcome-box {
        text-align: center;
        margin-bottom: 20px;
    }

    .welcome-box h2 {
        margin-bottom: 4px;
        color: #2a55a0;
    }

    .admin-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
        gap: 18px;
    }
</style>

</head>
<body>

<!-- Admin Navbar -->
<div class="navbar">
    <div class="brand">Admin Panel</div>
    <ul class="nav-links">
        <li>
            <a href="<%=request.getContextPath()%>/Admin/quizList.jsp">Quizzes</a>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/Admin/AddQuestion.jsp">Add Question</a>
        </li>
        <li>
        	<a href="<%=request.getContextPath()%>/Admin/leaderboard.jsp">Leaderboard </a>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
        </li>
    </ul>
</div>


<main class="layout-wide">

    <!-- Welcome -->
    <div class="welcome-box">
        <h2>Welcome, <strong><%= admin.getUsername() %></strong></h2>
        <div class="muted">Manage quizzes and questions</div>
    </div>

    <!-- Main actions -->
    <div class="admin-grid">

        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Quiz Manager</h3>
                <span class="badge">quizzes</span>
            </div>

            <p class="muted">
                Add some new quizzes to test your flocks...!
            </p>

            <div style="display:flex; gap:10px; flex-wrap:wrap;">
                <a class="btn btn-primary"
                   href="<%=request.getContextPath()%>/Admin/createQuiz.jsp">
                    Create Quiz
                </a>

                <a class="btn btn-secondary"
                   href="<%=request.getContextPath()%>/Admin/quizList.jsp">
                    Quiz List
                </a>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Question Manager</h3>
                <span class="badge">questions</span>
            </div>

            <p class="muted">
                Add questions to check your flocks...!
            </p>

            <div style="display:flex; gap:10px; flex-wrap:wrap;">
                <a class="btn btn-primary"
                   href="<%=request.getContextPath()%>/Admin/AddQuestion.jsp">
                    Add Question
                </a>

                <a class="btn btn-secondary"
                   href="<%=request.getContextPath()%>/QuestionListServlet">
                    Question List
                </a>
            </div>
        </div>

    </div>
</main>

</body>
</html>
