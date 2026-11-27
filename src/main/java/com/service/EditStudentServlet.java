
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/editStudent")
public class EditStudentServlet extends HttpServlet {

    // Open Edit Profile Page
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check Student Login
        if (session == null ||
                !"student".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        // Get Logged-in Student
        Student student = (Student) session.getAttribute("student");

        if (student == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.setAttribute("student", student);

        // Open Edit Form
        request.getRequestDispatcher("editstudent.jsp")
                .forward(request, response);
    }

    // Update Student Details
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check Student Login
        if (session == null ||
                !"student".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");

        if (student == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        StudentDAO dao = new StudentDAO();

        try {

            // Read Updated Details
            student.setName(request.getParameter("name"));

            student.setAge(
                Integer.parseInt(request.getParameter("age"))
            );

            student.setGender(request.getParameter("gender"));
            student.setMobile(request.getParameter("mobile"));
            student.setDepartment(request.getParameter("department"));
            student.setAddress(request.getParameter("address"));

            student.setMarks(
                Double.parseDouble(request.getParameter("marks"))
            );

            student.setSkills(request.getParameter("skills"));

            // Update Student Details
            boolean status = dao.updateStudent(student);

            if (status) {

                dao.commit();

                // Update Session Student Object
                session.setAttribute("student", student);

                // Success Message
                session.setAttribute("updateMessage",
                        "Student details updated successfully!");

                response.sendRedirect("student.jsp");

            } else {

                dao.rollback();

                request.setAttribute("status",
                        "Student details update failed!");

                request.setAttribute("student", student);

                request.getRequestDispatcher("editstudent.jsp")
                        .forward(request, response);
            }

        } catch (NumberFormatException e) {

            dao.rollback();

            request.setAttribute("status",
                    "Please enter valid age and marks.");

            request.setAttribute("student", student);

            request.getRequestDispatcher("editstudent.jsp")
                    .forward(request, response);

        } finally {

            dao.closeConnection();
        }
    }
}
