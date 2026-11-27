
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Campus Placement Management System</title>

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

.nav-btn {
    background: #ffbd35;
    color: #172b4d;
    padding: 13px 23px;
    border-radius: 5px;
}

/* Hero Section */
.hero {
    min-height: 590px;
    background: url("images/campus-students.png") center center / cover no-repeat;
    display: flex;
    align-items: center;
    padding: 70px 8%;
    color: white;
}

.hero-content {
    max-width: 750px;
}

.hero h1 {
    font-size: 48px;
    line-height: 1.2;
    margin-bottom: 25px;
    font-weight: bold;
}

.hero p {
    font-size: 19px;
    line-height: 1.8;
    color: #eeeeee;
    margin-bottom: 30px;
}

.btn {
    display: inline-block;
    padding: 15px 30px;
    margin-right: 15px;
    background: #ffbd35;
    color: #172b4d;
    text-decoration: none;
    font-weight: bold;
    border-radius: 5px;
}

.btn:hover {
    background: white;
}

/* Information Cards */
.container {
    display: flex;
    justify-content: space-between;
    gap: 30px;
    background: white;
    width: 84%;
    margin: -70px auto 50px;
    position: relative;
    padding: 45px 35px;
    border-radius: 8px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.12);
}

.card {
    flex: 1;
}

.card h2 {
    font-size: 25px;
    color: #172b4d;
    margin-bottom: 20px;
}

.card p {
    color: #666;
    font-size: 15px;
    line-height: 1.8;
}

/* Footer */
footer {
    background: #172b4d;
    color: white;
    text-align: center;
    padding: 22px;
    margin-top: 40px;
}

@media(max-width: 768px) {
    nav {
        height: auto;
        padding: 20px;
        flex-wrap: wrap;
        gap: 20px;
    }

    nav a {
        margin: 5px;
    }

    .hero h1 {
        font-size: 34px;
    }

    .container {
        flex-direction: column;
        margin-top: 30px;
    }
}
</style>
</head>

<body>

<!-- Navigation Bar -->
<nav>
    <div class="logo"> PLACEMENT BOSS</div>

    <div>
        <a href="index.jsp">HOME</a>
        <a href="#about">ABOUT US</a>
        <a href="#students">STUDENTS</a>
        <a href="#recruiters">RECRUITERS</a>
        <a href="login.jsp">LOGIN</a>
        <a href="register.jsp" class="nav-btn">REGISTER</a>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">

        <h1>
            CONNECT STUDENTS WITH OPPORTUNITIES
            BUILD YOUR CAREER WITH CONFIDENCE
        </h1>

        <p>
            A centralized Campus Placement Management System
            designed to connect students, recruiters, and administrators
            through a simple and efficient placement platform.
            Manage profiles and make campus recruitment easier.
        </p>

        <a href="login.jsp" class="btn">LOGIN</a>
        <a href="register.jsp" class="btn">GET STARTED</a>

    </div>
</section>

<!-- Information Section -->
<div class="container" id="about">

    <div class="card" id="students">
        <h2>STUDENTS</h2>
        <p>
            Create your personal profile, manage your academic
            details, and explore recruiter information.
            Keep your profile updated and take the next step
            towards your dream career.
        </p>
    </div>

    <div class="card" id="recruiters">
        <h2>RECRUITERS</h2>
        <p>
            Discover talented students and access their profiles.
            View academic information and identify suitable
            candidates for your organization's recruitment needs.
        </p>
    </div>

    <div class="card">
        <h2>ADMINISTRATION</h2>
        <p>
            Manage student and recruiter profiles from one
            centralized platform. Update information, maintain
            records, and simplify campus placement activities.
        </p>
    </div>

</div>

<!-- Footer -->
<footer>
    <p>
        © 2026 Campus Placement Management System.
        All Rights Reserved.
    </p>
</footer>

</body>
</html>
