<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Question</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=11" />

<style>
    /* Admin banner */
    .admin-banner {
        width: 100%;
        height: 160px;
        background-image: url('https://cdn.pixabay.com/photo/2017/06/10/07/16/clipboard-2389038_1280.png');
        background-repeat: no-repeat;
        background-position: center;
        background-size: contain;
        background-color: #f2f2f2;
        border-bottom: 2px solid #ccc;
    }

    .admin-box {
        max-width: 700px;
        margin: 25px auto;
        background: #ffffff;
        padding: 20px;
        border: 1px solid #d7d7d7;
        border-radius: 6px;
    }

    .admin-title {
        text-align: center;
        margin-bottom: 4px;
        color: #2a55a0;
    }

    .admin-subtitle {
        text-align: center;
        color: #666;
        margin-bottom: 18px;
        font-size: 0.95rem;
    }

    .message-success {
        background: #e6f6ee;
        border: 1px solid #b7ebcd;
        padding: 10px;
        margin-bottom: 12px;
        border-radius: 4px;
        color: #065f46;
        text-align: center;
    }

    .message-error {
        background: #fdecea;
        border: 1px solid #f5c2c7;
        padding: 10px;
        margin-bottom: 12px;
        border-radius: 4px;
        color: #842029;
        text-align: center;
    }
</style>

</head>
<body>

<!-- Admin Navbar -->
<div class="navbar">
    <div class="brand">Admin Panel</div>
    <ul class="nav-links">
        <li>
            <a href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">Dashboard</a>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/QuestionListServlet">Question List</a>
        </li>
    </ul>
</div>


<main class="layout-wide">

    <div class="admin-box">

        <h2 class="admin-title">Add New Question</h2>
        <div class="admin-subtitle">Fill all fields to save the question</div>

        <% 
            String success = request.getParameter("success");
            String error = request.getParameter("error");

            if (success != null) { 
        %>
            <div class="message-success"><%= success %></div>
        <% 
            } else if (error != null) { 
        %>
            <div class="message-error"><%= error %></div>
        <% } %>

        <form action="<%=request.getContextPath()%>/AddQuestionServlet"
              method="post"
              class="form">

            <label class="label">Category</label>
            <select class="input" name="category" required>
                <option value="">--Select Category--</option>
                <option value="Java">Java</option>
                <option value="Python">Python</option>
                <option value="Web Development">Web Development</option>
                <option value="Databases">Databases</option>
                <option value="Networking">Networking</option>
            </select>

            <label class="label">Question Text</label>
            <textarea class="input" name="questionText" rows="3" required></textarea>

            <label class="label">Option A</label>
            <input class="input" type="text" name="optionA" required />

            <label class="label">Option B</label>
            <input class="input" type="text" name="optionB" required />

            <label class="label">Option C</label>
            <input class="input" type="text" name="optionC" required />

            <label class="label">Option D</label>
            <input class="input" type="text" name="optionD" required />

            <label class="label">Correct Option</label>
            <select class="input" name="correctOption" required>
                <option value="">--Select Correct Option--</option>
                <option value="A">Option A</option>
                <option value="B">Option B</option>
                <option value="C">Option C</option>
                <option value="D">Option D</option>
            </select>

            <div style="text-align:center;">
                <button class="btn btn-primary" type="submit">
                    Add Question
                </button>
            </div>
        </form>

        <div style="text-align:center; margin-top:14px;">
            <a class="btn btn-secondary"
               href="<%=request.getContextPath()%>/Admin/AdminDashboard.jsp">
                Back to Dashboard
            </a>
        </div>

    </div>
</main>

</body>
</html>
