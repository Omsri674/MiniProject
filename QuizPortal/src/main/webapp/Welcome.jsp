<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>

    <!-- Link Flat Theme CSS -->
    <link rel="stylesheet" href="assets/styles.css?v=10">

    <!-- Google Material Icons -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

    <style>
        /* Special card layout for welcome page */
        .welcome-wrapper {
            height: 80vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .welcome-cards {
            display: flex;
            gap: 40px;
        }

        .welcome-card {
            background: var(--surface);
            width: 210px;
            height: 210px;
            border-radius: var(--radius);
            border: 1px solid var(--border);

            display: flex;
            justify-content: center;
            flex-direction: column;
            align-items: center;

            text-decoration: none;
            color: var(--text);

            box-shadow: 0px 1px 4px rgba(0,0,0,0.15);
            cursor: pointer;
            transition: 0.25s;
        }

        .welcome-card:hover {
            background: var(--surface-muted);
            transform: translateY(-4px);
        }

        .welcome-card .material-icons {
            font-size: 65px;
            color: var(--primary);
            margin-bottom: 12px;
        }

        .welcome-card h3 {
            margin: 0;
            font-size: 1.15rem;
        }

        @media (max-width: 640px) {
            .welcome-cards {
                flex-direction: column;
                gap: 20px;
            }
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="brand">Quiz Portal</div>
</div>

<!-- CENTERED CARDS -->
<div class="welcome-wrapper">
    <div class="welcome-cards">

        <a href="Admin/AdminLogin.jsp" class="welcome-card">
            <span class="material-icons">admin_panel_settings</span>
            <h3>Admin Login</h3>
        </a>

        <a href="User/UserLogin.jsp" class="welcome-card">
            <span class="material-icons">person</span>
            <h3>User Login</h3>
        </a>

    </div>
</div>

</body>
</html>
