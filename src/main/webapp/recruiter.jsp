
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Recruiter" %>

<%
    if (session.getAttribute("role") == null ||
        !"recruiter".equals(session.getAttribute("role"))) {

        response.sendRedirect("login.jsp");
        return;
    }

    Recruiter r = (Recruiter) session.getAttribute("recruiter");

    if (r == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get and remove success message
    String updateMessage =
        (String) session.getAttribute("updateMessage");

    session.removeAttribute("updateMessage");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Recruiter Dashboard</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Background */
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    background-attachment: fixed;
    color: #333;
    min-height: 100vh;
}

/* Header */
header {
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    color: white;
    text-align: center;
    padding: 25px;
}

header h1 {
    font-size: 30px;
}

/* Navigation Bar */
nav {
    background: #172b4d;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 30px;
    padding: 18px;
    flex-wrap: wrap;
}

nav a {
    color: white;
    text-decoration: none;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

nav a:hover {
    color: #ffbd35;
}

/* Success Message */
.success-message {
    width: 90%;
    max-width: 500px;
    margin: 20px auto;
    padding: 15px;
    background: #d4edda;
    color: #155724;
    border: 1px solid #c3e6cb;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    font-size: 16px;
}

/* Welcome Message */
.welcome {
    text-align: center;
    color: white;
    font-size: 25px;
    margin-top: 30px;
    margin-bottom: 10px;
}

/* Profile Card Container */
#recruiterCardContainer {
    width: 100%;
    min-height: 65vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 25px 15px;
}

/* Recruiter Profile Card */
#recruiterCard {
    width: 90%;
    max-width: 500px;
    background: white;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.25);
}

/* Card Heading */
#recruiterCard h3 {
    text-align: center;
    color: #172b4d;
    font-size: 23px;
    margin-bottom: 20px;
    padding-bottom: 12px;
    border-bottom: 3px solid #e75b83;
}

/* Profile Details */
#recruiterCard p {
    padding: 13px 10px;
    border-bottom: 1px solid #ddd;
    font-size: 16px;
    color: #333;
    overflow-wrap: anywhere;
}

#recruiterCard p b {
    color: #172b4d;
}

/* Responsive Design */
@media (max-width: 600px) {

    header h1 {
        font-size: 23px;
    }

    nav {
        gap: 15px;
        padding: 15px;
    }

    nav a {
        font-size: 14px;
    }

    .welcome {
        font-size: 21px;
    }

    #recruiterCard {
        padding: 20px;
    }

    #recruiterCard p {
        font-size: 14px;
    }

    .success-message {
        font-size: 14px;
    }
}

</style>

</head>

<body>

<header>
    <h1>Recruiter Dashboard</h1>
</header>

<nav>
    <a href="recruiter.jsp">Home</a>
    <a href="editRecruiter">Edit My Profile</a>
    <a href="index.jsp">Logout</a>
</nav>

<!-- Success Message -->
<% if (updateMessage != null) { %>

    <div class="success-message">
        &#10004; <%=updateMessage%>
    </div>

<% } %>

<!-- Welcome Message -->
<h2 class="welcome">
    Welcome, <%=r.getHrName()%>!
</h2>

<!-- Recruiter Profile -->
<div id="recruiterCardContainer">

    <div id="recruiterCard">

        <h3>Recruiter Profile</h3>

        <p><b>Recruiter ID:</b> <%=r.getId()%></p>

        <p><b>Company Name:</b> <%=r.getCompanyName()%></p>

        <p><b>Email:</b> <%=r.getEmail()%></p>

        <p><b>HR Name:</b> <%=r.getHrName()%></p>

        <p><b>Mobile:</b> <%=r.getMobile()%></p>

        <p><b>Location:</b> <%=r.getLocation()%></p>

    </div>

</div>

</body>
</html>
