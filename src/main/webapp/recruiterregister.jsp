
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String registrationMessage =
            (String) session.getAttribute("recruiterRegistrationMessage");

    session.removeAttribute("recruiterRegistrationMessage");

    String status = (String) request.getAttribute("status");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Registration - Campus Placement</title>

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
    min-height: 85px;
    background: #172b4d;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 15px 8%;
}

.logo {
    color: white;
    font-size: 25px;
    font-weight: bold;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-size: 15px;
    font-weight: bold;
}

nav a:hover {
    color: #ffbd35;
}

/* Main Background */
.main-section {
    min-height: 580px;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    padding: 55px 20px;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Registration Card */
.register-card {
    width: 750px;
    max-width: 100%;
    background: white;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

.register-card h1 {
    color: #172b4d;
    text-align: center;
    font-size: 30px;
    margin-bottom: 12px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 30px;
    line-height: 1.6;
}

/* Success Message */
.success-message {
    width: 100%;
    padding: 15px;
    background: #d4edda;
    color: #155724;
    border: 1px solid #c3e6cb;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    font-size: 16px;
    margin-bottom: 20px;
}

/* Error Message */
.error-message {
    width: 100%;
    padding: 12px;
    background: #f8d7da;
    color: #721c24;
    border: 1px solid #f5c6cb;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    margin-bottom: 20px;
}

/* Form Grid */
.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 22px 25px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.form-group label {
    color: #172b4d;
    font-weight: bold;
    margin-bottom: 9px;
}

.form-group input {
    padding: 13px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    outline: none;
}

.form-group input:focus {
    border-color: #563b75;
    box-shadow: 0 0 5px rgba(86,59,117,0.3);
}

/* Submit Button */
.button-area {
    text-align: center;
    margin-top: 35px;
}

button {
    background: #ffbd35;
    color: #172b4d;
    border: none;
    padding: 15px 40px;
    font-size: 17px;
    font-weight: bold;
    border-radius: 6px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #172b4d;
    color: white;
}

/* Back Link */
.back-link {
    display: block;
    text-align: center;
    margin-top: 25px;
    color: #563b75;
    text-decoration: none;
    font-weight: bold;
}

.back-link:hover {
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
@media(max-width: 650px) {
    nav {
        flex-wrap: wrap;
        gap: 15px;
    }

    nav a {
        margin: 5px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .register-card {
        padding: 25px 20px;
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
        <a href="login.jsp">LOGIN</a>
        <a href="register.jsp">REGISTER</a>
    </div>
</nav>

<!-- Recruiter Registration -->
<section class="main-section">

    <div class="register-card">

        <h1>RECRUITER REGISTRATION</h1>

        <p class="subtitle">
            Register your organization and connect with talented
            students for your recruitment requirements.
        </p>

        <!-- Success Message -->
        <% if (registrationMessage != null) { %>

            <div class="success-message">
                &#10004; <%= registrationMessage %>
            </div>

        <% } %>

        <!-- Error Message -->
        <% if (status != null && !"success".equals(status)) { %>

            <div class="error-message">
                <%= status %>
            </div>

        <% } %>

        <!-- Registration Form -->
        <form action="recruiterRegister" method="post">

            <div class="form-grid">

                <div class="form-group">
                    <label>Company Name</label>
                    <input type="text"
                           name="companyName"
                           placeholder="Enter company name"
                           required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email"
                           name="email"
                           placeholder="Enter company email"
                           required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password"
                           name="password"
                           placeholder="Create password"
                           required>
                </div>

                <div class="form-group">
                    <label>HR Name</label>
                    <input type="text"
                           name="hrName"
                           placeholder="Enter HR name">
                </div>

                <div class="form-group">
                    <label>Mobile</label>
                    <input type="text"
                           name="mobile"
                           placeholder="Enter mobile number">
                </div>

                <div class="form-group">
                    <label>Location</label>
                    <input type="text"
                           name="location"
                           placeholder="Enter company location">
                </div>

            </div>

            <div class="button-area">
                <button type="submit">
                    REGISTER RECRUITER
                </button>
            </div>

        </form>

        <a href="register.jsp" class="back-link">
            &#8592; Back to Registration
        </a>

    </div>

</section>

<!-- Footer -->
<footer>
    <p>
        &copy; 2026 Campus Placement Management System.
        All Rights Reserved.
    </p>
</footer>

</body>
</html>
