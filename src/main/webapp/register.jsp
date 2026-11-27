
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - Campus Placement</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f5f6fa;
    min-height: 100vh;
}

/* Navigation */
nav {
    height: 85px;
    background: #172b4d;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 8%;
}

.logo {
    color: white;
    font-size: 25px;
    font-weight: bold;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 28px;
    font-size: 15px;
    font-weight: bold;
}

nav a:hover {
    color: #ffbd35;
}

/* Main Section */
.main-section {
    min-height: 580px;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 50px 20px;
}

/* Registration Card */
.register-card {
    background: white;
    width: 650px;
    padding: 45px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

.register-card h1 {
    color: #172b4d;
    font-size: 32px;
    margin-bottom: 12px;
}

.register-card p {
    color: #777;
    font-size: 16px;
    margin-bottom: 35px;
}

.register-card h2 {
    color: #172b4d;
    font-size: 22px;
    margin-bottom: 30px;
}

/* Registration Options */
.option {
    display: block;
    text-decoration: none;
    background: #172b4d;
    color: white;
    padding: 20px;
    margin: 18px 0;
    border-radius: 7px;
    font-size: 18px;
    font-weight: bold;
    transition: 0.3s;
}

.option:hover {
    background: #ffbd35;
    color: #172b4d;
    transform: translateY(-3px);
}

/* Back Link */
.back {
    display: inline-block;
    margin-top: 20px;
    color: #24476b;
    text-decoration: none;
    font-weight: bold;
}

.back:hover {
    color: #e75b83;
}

/* Footer */
footer {
    background: #172b4d;
    color: white;
    text-align: center;
    padding: 22px;
}

/* Responsive */
@media(max-width: 768px) {
    nav {
        height: auto;
        padding: 20px;
        flex-wrap: wrap;
        gap: 15px;
    }

    nav a {
        margin: 5px;
    }

    .register-card {
        width: 100%;
        padding: 30px 20px;
    }
}
</style>
</head>

<body>

<!-- Navigation -->
<nav>
    <div class="logo">CAMPUS PLACEMENT</div>

    <div>
        <a href="index.jsp">HOME</a>
        <a href="index.jsp#about">ABOUT US</a>
        <a href="login.jsp">LOGIN</a>
        <a href="register.jsp" style="color:#ffbd35;">REGISTER</a>
    </div>
</nav>

<!-- Registration Section -->
<section class="main-section">

    <div class="register-card">

        <h1>CREATE YOUR ACCOUNT</h1>

        <p>
            Join our Campus Placement Management System
            and take the next step towards your career.
        </p>

        <h2>Select Registration Type</h2>

        <a href="studentregister.jsp" class="option">
            STUDENT REGISTRATION
        </a>

        <a href="recruiterregister.jsp" class="option">
            RECRUITER REGISTRATION
        </a>

        <a href="index.jsp" class="back">
            ← Back to Home
        </a>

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
