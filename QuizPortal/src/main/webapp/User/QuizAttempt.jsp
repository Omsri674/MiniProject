<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attempt Quiz</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css" />

<style>
    /* Page-specific simple styling */
    .quiz-banner {
        width: 100%;
        height: 180px;
        background-image: url('https://d1ymz67w5raq8g.cloudfront.net/Pictures/780xany/6/5/5/509655_shutterstock_1506580442_769367.jpg');
        background-size: contain;
        background-position: center;
    }

    .quiz-box {
        max-width: 850px;
        margin: 25px auto;
        background: #ffffff;
        padding: 18px;
        border: 1px solid #d7d7d7;
        border-radius: 6px;
    }

    .quiz-title {
        text-align: center;
        margin-bottom: 5px;
    }

    .quiz-subtitle {
        text-align: center;
        color: #666;
        margin-bottom: 18px;
    }

    .quiz-question {
        margin-bottom: 18px;
    }

    .option input {
        margin-right: 8px;
    }

    .submit-area {
        text-align: center;
        margin-top: 20px;
    }
</style>

</head>
<body>

<jsp:include page="UserHeader.jsp" />




<div class="quiz-banner"></div>

<%
    List<Map<String,Object>> questions =
        (List<Map<String,Object>>) session.getAttribute("questions");
    if (questions == null) {
        response.sendRedirect("User/UserDashboard.jsp");
        return;
    }
%>

<div class="quiz-box">
    <h2 class="quiz-title">Quiz Attempt</h2>
    <div class="quiz-subtitle">Read the questions carefully and choose one option</div>

    <form action="../submitQuiz" method="post">
        <%
            int qNo = 1;
            for (Map<String,Object> q : questions) {
        %>

        <div class="quiz-question">
            <p>
                <strong><%= qNo++ %>. <%= q.get("question_text") %></strong>
            </p>

            <label class="option">
                <input type="radio" name="q<%= q.get("id") %>" value="A">
                <%= q.get("option_a") %>
            </label>

            <label class="option">
                <input type="radio" name="q<%= q.get("id") %>" value="B">
                <%= q.get("option_b") %>
            </label>

            <label class="option">
                <input type="radio" name="q<%= q.get("id") %>" value="C">
                <%= q.get("option_c") %>
            </label>

            <label class="option">
                <input type="radio" name="q<%= q.get("id") %>" value="D">
                <%= q.get("option_d") %>
            </label>
        </div>

        <% } %>

        <div class="submit-area">
            <button class="btn btn-primary" type="submit">
                Submit Quiz
            </button>
        </div>
    </form>
</div>

</body>
</html>
