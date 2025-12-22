<%@ page import="java.sql.*, com.quiz.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Leaderboard</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/assets/styles.css?v=6" />


<style>
    /* Simple banner only (page-specific) */
    .banner {
        width: 100%;
        height: 160px;
        background-image: url('https://imgs.search.brave.com/nOEMuZJ9cHLS7CbTQa4L0IpzWvf0lDloQygwwU8eP9w/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wNDAv/NDcxLzc5MC9zbWFs/bC9yZWFsaXN0aWMt/Z29sZGVuLXRyb3Bo/eS13aXRoLWNoZWNr/ZXJlZC1mbGFnLXJh/Y2luZy1jaGFtcGlv/bnNoaXAtYmFja2dy/b3VuZC1hbmQtcmVk/LXJpYmJvbi1pbGx1/c3RyYXRpb24tdmVj/dG9yLmpwZw');
        background-size: cover;
        background-position: center;
        border-bottom: 2px solid #ccc;
    }

    .leaderboard-box {
        background: #ffffff;
        max-width: 850px;
        margin: 25px auto;
        padding: 18px;
        border: 1px solid #d7d7d7;
        border-radius: 6px;
    }

    h2 {
        margin: 0;
        text-align: center;
        font-size: 1.4rem;
        color: #333;
    }

    .subtitle {
        text-align: center;
        color: #777;
        margin: 6px 0 18px;
    }

    /* Table simplified — global table styles still used */
    table {
        background: white;
        border: 1px solid #d7d7d7;
        width: 100%;
    }

    tr:hover {
        background: #f1f1f1;
    }

    .footer {
        margin-top: 16px;
        text-align: center;
    }
</style>

</head>
<body>

<jsp:include page="UserHeader.jsp" />

<div class="banner"></div>

<div class="leaderboard-box">
    <h2>Leaderboard</h2>
    <div class="subtitle">Top scores across all quizzes</div>

    <table class="table">
        <tr>
            <th>Rank</th>
            <th>Username</th>
            <th>Quiz</th>
            <th>Score</th>
        </tr>

        <%
            try (Connection conn = DBConnection.getConnection()) {
                PreparedStatement ps = conn.prepareStatement(
                    "SELECT u.username, q.name, r.score FROM result r " +
                    "JOIN user u ON r.user_id=u.userid JOIN quiz q ON r.quiz_id=q.id " +
                    "ORDER BY r.score DESC"
                );
                
                ResultSet rs = ps.executeQuery();
                int rank = 1;
                while (rs.next()) {
        %>

        <tr>
            <td><%= rank++ %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getInt("score") %></td>
        </tr>

        <% 
                }
            } catch (Exception e) { 
                out.println("Error: " + e.getMessage()); 
            } 
        %>
    </table>

    <div class="footer">
        <a class="btn btn-secondary" href="<%=request.getContextPath()%>/User/UserDashboard.jsp">
            Back to Dashboard
        </a>
    </div>
</div>

</body>
</html>
