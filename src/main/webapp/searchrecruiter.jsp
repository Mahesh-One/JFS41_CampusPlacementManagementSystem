
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Recruiter" %>

<%
    if (session.getAttribute("role") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Recruiter r = (Recruiter) request.getAttribute("recruiter");
    String status = (String) request.getAttribute("status");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Recruiter</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f5f6fa;
            color: #333;
        }

        header {
            background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
            color: white;
            text-align: center;
            padding: 25px;
        }

        header h1 {
            font-size: 30px;
            letter-spacing: 1px;
        }

        nav {
            background-color: #172b4d;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 30px;
            padding: 16px;
            flex-wrap: wrap;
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

        .container {
            background-color: white;
            width: 65%;
            max-width: 850px;
            margin: 35px auto;
            padding: 30px;
            border: 1px solid #e2e2e2;
            border-radius: 12px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.10);
            text-align: center;
        }

        h2 {
            color: #172b4d;
            font-size: 24px;
            margin-bottom: 20px;
        }

        label {
            display: block;
            color: #563b75;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            padding: 12px;
            width: 65%;
            margin: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            font-size: 15px;
        }

        input:focus {
            border-color: #e75b83;
            box-shadow: 0 0 5px rgba(231,91,131,0.3);
        }

        button {
            background-color: #e75b83;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
            transition: 0.3s;
        }

        button:hover {
            background-color: #c83d68;
        }

        .status {
            color: #c83d68;
            margin-top: 18px;
            font-size: 16px;
        }

        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
            border-radius: 8px;
            overflow: hidden;
        }

        td {
            border: 1px solid #e5e5e5;
            padding: 13px;
            text-align: left;
            font-size: 14px;
        }

        td:first-child {
            background-color: #f3eff8;
            color: #172b4d;
            width: 40%;
        }

        tr:nth-child(even) td:last-child {
            background-color: #faf9fc;
        }

        .back-btn {
            display: inline-block;
            background-color: #ffbd35;
            color: #172b4d;
            text-decoration: none;
            padding: 12px 24px;
            margin-top: 25px;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }

        .back-btn:hover {
            background-color: #e5a51f;
        }

        @media (max-width: 768px) {
            header h1 {
                font-size: 23px;
            }

            nav {
                gap: 15px;
            }

            .container {
                width: 95%;
                padding: 20px;
            }

            input {
                width: 90%;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>Search Recruiter</h1>
</header>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="allStudents">View Students</a>
    <a href="allRecruiters">View Recruiters</a>
    <a href="searchstudent.jsp">Search Student</a>
    <a href="searchrecruiter.jsp">Search Recruiter</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">

    <h2>Search Recruiter</h2>

    <form action="searchRecruiter" method="post">

        <label>Enter Recruiter Email:</label>

        <input type="email" name="email"
            placeholder="Enter Recruiter Email" required>

        <br>

        <button type="submit">Search Recruiter</button>

    </form>

    <% if (status != null) { %>
        <h3 class="status"><%=status%></h3>
    <% } %>

    <% if (r != null) { %>

        <h2>Recruiter Details</h2>

        <table>
            <tr>
                <td><b>Recruiter ID</b></td>
                <td><%=r.getId()%></td>
            </tr>

            <tr>
                <td><b>Company Name</b></td>
                <td><%=r.getCompanyName()%></td>
            </tr>

            <tr>
                <td><b>Email</b></td>
                <td><%=r.getEmail()%></td>
            </tr>

            <tr>
                <td><b>HR Name</b></td>
                <td><%=r.getHrName()%></td>
            </tr>

            <tr>
                <td><b>Mobile</b></td>
                <td><%=r.getMobile()%></td>
            </tr>

            <tr>
                <td><b>Location</b></td>
                <td><%=r.getLocation()%></td>
            </tr>
        </table>

    <% } %>

    <a class="back-btn" href="admin.jsp">
        Back to Admin Dashboard
    </a>

</div>

</body>
</html>
