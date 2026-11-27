
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Admin session validation
    if (session.getAttribute("role") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    int studentCount = 0;
    int recruiterCount = 0;
    String dbError = null;

    // Database connection
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/campusplacement",
                "root",
                "root");
             Statement st = con.createStatement()) {

            // Count total students
            try (ResultSet rs1 =
                    st.executeQuery("SELECT COUNT(*) FROM students")) {
                if (rs1.next()) {
                    studentCount = rs1.getInt(1);
                }
            }

            // Count total recruiters
            try (ResultSet rs2 =
                    st.executeQuery("SELECT COUNT(*) FROM recruiters")) {
                if (rs2.next()) {
                    recruiterCount = rs2.getInt(1);
                }
            }
        }

    } catch (Exception e) {
        application.log("Dashboard database error", e);
        dbError = "Unable to load counts. Please check database connection and table names.";
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Campus Placement</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f5f6fa;
}

/* Header */
header {
    background: #172b4d;
    color: white;
    text-align: center;
    padding: 25px;
}

header h1 {
    font-size: 30px;
    letter-spacing: 1px;
}

/* Navigation */
nav {
    min-height: 70px;
    background: #172b4d;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 30px;
    padding: 15px 5%;
    flex-wrap: wrap;
    border-top: 1px solid rgba(255,255,255,0.15);
}

nav a {
    color: white;
    text-decoration: none;
    font-size: 15px;
    font-weight: bold;
    transition: 0.3s;
}

nav a:hover {
    color: #ffbd35;
}

/* Main Background */
.main-section {
    min-height: 580px;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    padding: 65px 20px;
}

/* Dashboard Container */
.container {
    max-width: 1100px;
    margin: auto;
    text-align: center;
}

.container h2 {
    color: white;
    font-size: 34px;
    margin-bottom: 12px;
}

.container > p {
    color: #f1eaf5;
    font-size: 17px;
    line-height: 1.6;
}

/* Cards */
.card-container {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 40px;
    margin-top: 55px;
    flex-wrap: wrap;
}

.card {
    width: 300px;
    min-height: 230px;
    background: white;
    border-radius: 12px;
    padding: 35px 25px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    text-decoration: none;
    color: #172b4d;
    transition: 0.3s;
    border-bottom: 6px solid #ffbd35;
}

.card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0,0,0,0.3);
}

.card h3 {
    font-size: 22px;
    margin-bottom: 20px;
    color: #563b75;
}

.card h1 {
    font-size: 55px;
    color: #172b4d;
    margin: 15px 0;
}

.card p {
    font-size: 16px;
    color: #777;
}

/* Error Message */
.error {
    background: white;
    color: #d93025;
    padding: 15px;
    border-radius: 6px;
    margin: 25px auto 0;
    max-width: 600px;
}

/* Footer */
footer {
    background: #172b4d;
    color: white;
    text-align: center;
    padding: 22px;
}

/* Responsive */
@media(max-width: 650px) {
    header h1 {
        font-size: 24px;
    }

    nav {
        gap: 18px;
    }

    nav a {
        font-size: 13px;
    }

    .main-section {
        padding: 45px 15px;
    }

    .container h2 {
        font-size: 27px;
    }

    .card-container {
        gap: 25px;
    }

    .card {
        width: 100%;
        max-width: 350px;
    }
}
</style>
</head>

<body>

<!-- Header -->
<header>
    <h1>CAMPUS PLACEMENT MANAGEMENT SYSTEM</h1>
</header>

<!-- Navigation -->
<nav>
    <a href="admin.jsp">HOME</a>
    <a href="allStudents">VIEW STUDENTS</a>
    <a href="allRecruiters">VIEW RECRUITERS</a>
    <a href="searchstudent.jsp">SEARCH STUDENT</a>
    <a href="searchrecruiter.jsp">SEARCH RECRUITER</a>
    <a href="logout">LOGOUT</a>
</nav>

<!-- Admin Dashboard -->
<section class="main-section">

    <div class="container">

        <h2>WELCOME ADMIN</h2>

        <p>
            Manage student and recruiter records from your dashboard.
        </p>

        <% if (dbError != null) { %>
            <p class="error"><%= dbError %></p>
        <% } %>

        <div class="card-container">

            <!-- Student Count Card -->
            <a href="allStudents" class="card">

                <h3>TOTAL STUDENTS</h3>

                <h1><%= studentCount %></h1>

                <p>Registered Students</p>

            </a>

            <!-- Recruiter Count Card -->
            <a href="allRecruiters" class="card">

                <h3>TOTAL RECRUITERS</h3>

                <h1><%= recruiterCount %></h1>

                <p>Registered Recruiters</p>

            </a>

        </div>

    </div>

</section>

<!-- Footer -->
<footer>
    <p>
        © 2026 Campus Placement Management System.
        All Rights Reserved.
    </p>
</footer>

</body>
</html>
