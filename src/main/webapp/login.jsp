
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Campus Placement</title>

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

/* Login Background */
.main-section {
    min-height: 580px;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 45px 20px;
}

/* Login Card */
.login-card {
    width: 450px;
    background: white;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

.login-card h1 {
    color: #172b4d;
    text-align: center;
    font-size: 32px;
    margin-bottom: 12px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 30px;
    line-height: 1.5;
}

.status {
    text-align: center;
    color: #d93025;
    margin-bottom: 15px;
}

/* Form */
form label {
    display: block;
    color: #172b4d;
    font-weight: bold;
    margin-bottom: 9px;
    margin-top: 18px;
}

form input,
form select {
    width: 100%;
    padding: 13px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    outline: none;
}

form input:focus,
form select:focus {
    border-color: #563b75;
    box-shadow: 0 0 5px rgba(86,59,117,0.3);
}

/* Login Button */
button {
    width: 100%;
    margin-top: 28px;
    padding: 14px;
    background: #ffbd35;
    color: #172b4d;
    border: none;
    border-radius: 6px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #172b4d;
    color: white;
}

/* Register Link */
.register-link {
    text-align: center;
    margin-top: 25px;
    color: #666;
}

.register-link a {
    color: #563b75;
    text-decoration: none;
    font-weight: bold;
}

.register-link a:hover {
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

    .login-card {
        width: 100%;
        padding: 30px 22px;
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
        <a href="login.jsp" style="color:#ffbd35;">LOGIN</a>
        <a href="register.jsp">REGISTER</a>
    </div>
</nav>

<!-- Login Section -->
<section class="main-section">

    <div class="login-card">

        <h1>WELCOME BACK!</h1>

        <p class="subtitle">
            Login to your Campus Placement account
            and continue your journey.
        </p>

        <p class="status">${status}</p>

        <form action="login" method="post">

            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter your password" required>

            <label>Login As</label>
            <select name="role" required>
                <option value="">Select your role</option>
                <option value="admin">Admin</option>
                <option value="student">Student</option>
                <option value="recruiter">Recruiter</option>
            </select>

            <button type="submit">LOGIN</button>

        </form>

        <div class="register-link">
            Don't have an account?
            <a href="register.jsp">Register Here</a>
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
