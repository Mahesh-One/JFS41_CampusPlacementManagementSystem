
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Student" %>

<%
    if (session.getAttribute("role") == null ||
        !"student".equals(session.getAttribute("role"))) {

        response.sendRedirect("login.jsp");
        return;
    }

    Student s = (Student) session.getAttribute("student");

    if (s == null) {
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
    <title>Student Dashboard</title>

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
    padding: 30px 15px;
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
    margin: 30px 15px 10px;
    color: white;
    font-size: 25px;
}

/* Student Card Container */
#studentCardContainer {
    width: 100%;
    min-height: 65vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 25px 15px 45px;
}

/* Student Card */
#studentCard {
    width: 100%;
    max-width: 550px;
    background: white;
    border: 2px solid #e75b83;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 5px 18px rgba(0,0,0,0.2);
}

/* Card Heading */
#studentCard h3 {
    text-align: center;
    color: #563b75;
    font-size: 23px;
    margin-bottom: 20px;
    padding-bottom: 15px;
    border-bottom: 2px solid #ffbd35;
}

/* Profile Details */
#studentCard p {
    padding: 12px 10px;
    border-bottom: 1px solid #eee;
    font-size: 16px;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

#studentCard p b {
    color: #172b4d;
    display: inline-block;
    min-width: 125px;
}

/* Responsive Design */
@media (max-width: 600px) {

    header h1 {
        font-size: 24px;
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

    #studentCard {
        padding: 20px;
    }

    #studentCard p {
        font-size: 14px;
    }

    #studentCard p b {
        min-width: 105px;
    }

    .success-message {
        font-size: 14px;
    }
}

</style>

</head>

<body>

<header>
    <h1>Student Dashboard</h1>
</header>

<nav>
    <a href="student.jsp">Home</a>
    <a href="editStudent">Edit My Profile</a>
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
    Welcome, <%=s.getName()%>!
</h2>

<!-- Student Profile -->
<div id="studentCardContainer">

    <div id="studentCard">

        <h3>Student Profile</h3>

        <p><b>Student ID:</b> <%=s.getId()%></p>

        <p><b>Name:</b> <%=s.getName()%></p>

        <p><b>Email:</b> <%=s.getEmail()%></p>

        <p><b>Age:</b> <%=s.getAge()%></p>

        <p><b>Gender:</b> <%=s.getGender()%></p>

        <p><b>Department:</b> <%=s.getDepartment()%></p>

        <p><b>Marks:</b> <%=s.getMarks()%></p>

        <p><b>Skills:</b> <%=s.getSkills()%></p>

        <p><b>Mobile:</b> <%=s.getMobile()%></p>

        <p><b>Address:</b> <%=s.getAddress()%></p>

    </div>

</div>

</body>
</html>
