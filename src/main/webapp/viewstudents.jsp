
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Student" %>

<%
    if (session.getAttribute("role") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Student> students =
        (List<Student>) request.getAttribute("students");

    String message = (String) session.getAttribute("message");

    if (message != null) {
        session.removeAttribute("message");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Students</title>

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
            flex-wrap: wrap;
            gap: 30px;
            padding: 16px;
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
            width: 92%;
            margin: 35px auto;
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            border: 1px solid #e2e2e2;
            box-shadow: 0 5px 18px rgba(0,0,0,0.10);
            text-align: center;
        }

        h2 {
            color: #172b4d;
            font-size: 25px;
            margin-bottom: 20px;
        }

        .message {
            color: #198754;
            font-weight: bold;
            background-color: #e8f7ee;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 15px;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            min-width: 700px;
        }

        th {
            background: linear-gradient(110deg, #563b75, #172b4d);
            color: white;
            padding: 15px 12px;
            font-size: 15px;
        }

        td {
            padding: 13px 12px;
            border-bottom: 1px solid #e5e5e5;
            font-size: 14px;
        }

        tr:nth-child(even) {
            background-color: #f8f7fb;
        }

        tr:hover {
            background-color: #fcecf1;
        }

        button {
            background-color: #e75b83;
            color: white;
            border: none;
            padding: 9px 18px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background-color: #c83d68;
            transform: translateY(-1px);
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
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>View Students</h1>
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

    <h2>Student Records</h2>

    <% if (message != null) { %>
        <p class="message"><%=message%></p>
    <% } %>

    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Department</th>
                <th>Marks</th>
                <th>Skills</th>
                <th>Delete</th>
            </tr>

            <%
                if (students != null && !students.isEmpty()) {
                    for (Student s : students) {
            %>

            <tr>
                <td><%=s.getId()%></td>
                <td><%=s.getName()%></td>
                <td><%=s.getEmail()%></td>
                <td><%=s.getDepartment()%></td>
                <td><%=s.getMarks()%></td>
                <td><%=s.getSkills()%></td>

                <td>
                    <form action="deleteStudent" method="post"
                        onsubmit="return confirm('Are you sure you want to delete this student?');">

                        <input type="hidden" name="id"
                            value="<%=s.getId()%>">

                        <button type="submit">Delete</button>
                    </form>
                </td>
            </tr>

            <%
                    }
                } else {
            %>

            <tr>
                <td colspan="7">No student records found.</td>
            </tr>

            <%
                }
            %>

        </table>
    </div>

    <a class="back-btn" href="admin.jsp">
        Back to Admin Dashboard
    </a>

</div>

</body>
</html>
