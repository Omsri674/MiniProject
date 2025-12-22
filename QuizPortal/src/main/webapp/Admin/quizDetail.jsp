<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quiz Created</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=4" />
</head>
<body>
<div class="navbar">
    <div class="brand">Quiz Created</div>
    <div class="nav-links">
        <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
        <a class="nav-cta" href="<%=request.getContextPath()%>/Admin/quizList.jsp">View Quizzes</a>
    </div>
</div>

<main class="layout-wide">
    <div class="card" style="max-width:520px; margin:auto; text-align:center;">
        <h2 class="card-title">Created Successfully</h2>
        <p class="muted">Your quiz has been saved. You can review it or add more questions.</p>
        <div style="display:flex; gap:10px; justify-content:center; flex-wrap:wrap;">
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/Admin/quizList.jsp">Go to Quiz List</a>
            <a class="btn btn-secondary" href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Back to Dashboard</a>
        </div>
    </div>
</main>
</body>
</html>