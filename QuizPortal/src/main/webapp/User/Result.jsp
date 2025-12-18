<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Result</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=9" />

<style>
    /* Page-specific styling */
    .result-banner {
        width: 100%;
        height: 170px;
        background-image: url('https://i.pinimg.com/736x/1a/2f/cb/1a2fcbb63ae85fd8a4527fb8d15a6f89.jpg');
        background-repeat: no-repeat;
        background-position: center;
        background-size:cover;
        background-color: #f2f2f2;
        border-bottom: 2px solid #ccc;
    }

    .result-box {
        max-width: 900px;
        margin: 25px auto;
        background: #ffffff;
        padding: 18px;
        border: 1px solid #d7d7d7;
        border-radius: 6px;
    }

    .score-title {
        text-align: center;
        margin-bottom: 5px;
        color: #2a55a0;
    }

    .score-subtitle {
        text-align: center;
        color: #666;
        margin-bottom: 18px;
    }

    .action-buttons {
        display: flex;
        gap: 12px;
        justify-content: center;
        margin-top: 18px;
        flex-wrap: wrap;
    }
</style>

</head>
<body>

<jsp:include page="UserHeader.jsp" />

<div class="result-banner"></div>

<div class="result-box">

    <h2 class="score-title">
        Your Score: <%= request.getAttribute("score") %>
    </h2>
    <div class="score-subtitle">
        Review your answers below
    </div>

    <table class="table">
        <tr>
            <th>Question</th>
            <th>Your Answer</th>
            <th>Correct Answer</th>
        </tr>

        <%
            List<Map<String,String>> review =
                (List<Map<String,String>>) request.getAttribute("review");

            for (Map<String,String> r : review) {
                String chosen = r.get("chosen");
                String correct = r.get("correct");
                boolean ok = chosen.equalsIgnoreCase(correct);
        %>

        <tr class="<%= ok ? "result-good" : "result-bad" %>">
            <td><%= r.get("question") %></td>
            <td><%= chosen %></td>
            <td><%= correct %></td>
        </tr>

        <% } %>
    </table>

    <div class="action-buttons">
        <a class="btn btn-secondary"
           href="<%=request.getContextPath()%>/User/LeaderBoard.jsp">
            View Leaderboard
        </a>

        <a class="btn btn-primary"
           href="<%=request.getContextPath()%>/User/UserDashboard.jsp">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>
