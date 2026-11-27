
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Student" %>

<%
    Student s = (Student) request.getAttribute("student");

    if (s == null) {
        response.sendRedirect("student.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student Details</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(110deg, #e75b83, #563b75, #172b4d);
    background-attachment: fixed;
    min-height: 100vh;
    color: #333;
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

/* Main Container */
.container {
    width: 90%;
    max-width: 650px;
    margin: 35px auto;
    background: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.25);
}

.container h2 {
    text-align: center;
    color: #172b4d;
    margin-bottom: 25px;
}

/* Form */
.form-group {
    margin-bottom: 17px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    color: #172b4d;
}

input,
select,
textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 7px;
    font-size: 15px;
    outline: none;
}

input:focus,
select:focus,
textarea:focus {
    border-color: #e75b83;
    box-shadow: 0 0 5px rgba(231,91,131,0.4);
}

input[readonly] {
    background: #eee;
    cursor: not-allowed;
}

/* Buttons */
button {
    width: 100%;
    padding: 13px;
    background: #e75b83;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #563b75;
}

/* Back Button */
.back {
    display: block;
    width: fit-content;
    margin: 20px auto 0;
    padding: 11px 22px;
    background: #ffbd35;
    color: #172b4d;
    text-decoration: none;
    border-radius: 7px;
    font-weight: bold;
    transition: 0.3s;
}

.back:hover {
    background: #e5a51e;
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

    .container {
        width: 94%;
        padding: 20px;
    }
}
</style>

</head>

<body>

<header>
    <h1>Edit Student Details</h1>
</header>

<nav>
    <a href="student.jsp">Home</a>
    <a href="editStudent">Edit My Profile</a>
    <a href="index.jsp">Logout</a>
</nav>

<div class="container">

    <h2>Update Your Profile</h2>

    <form action="editStudent" method="post">

        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name"
                value="<%=s.getName()%>" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email"
                value="<%=s.getEmail()%>" readonly>
        </div>

        <div class="form-group">
            <label>Age</label>
            <input type="number" name="age"
                value="<%=s.getAge()%>">
        </div>

        <div class="form-group">
            <label>Gender</label>
            <input type="text" name="gender"
                value="<%=s.getGender()%>">
        </div>

        <div class="form-group">
            <label>Mobile</label>
            <input type="text" name="mobile"
                value="<%=s.getMobile()%>">
        </div>

        <div class="form-group">
            <label>Department</label>
            <input type="text" name="department"
                value="<%=s.getDepartment()%>">
        </div>

        <div class="form-group">
            <label>Address</label>
            <textarea name="address" rows="3"><%=s.getAddress()%></textarea>
        </div>

        <div class="form-group">
            <label>Marks</label>
            <input type="number" name="marks"
                step="0.01" value="<%=s.getMarks()%>">
        </div>

        <div class="form-group">
            <label>Skills</label>
            <input type="text" name="skills"
                value="<%=s.getSkills()%>">
        </div>

        <button type="submit">Update Student</button>

    </form>

    <a href="student.jsp" class="back">Back to Dashboard</a>

</div>

</body>
</html>
