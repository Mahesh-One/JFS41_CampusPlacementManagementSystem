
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

@WebServlet("/studentRegister")

public class StudentRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        StudentDAO dao = null;

        try {

            // Create Student Object
            Student student = new Student();

            student.setName(request.getParameter("name"));
            student.setEmail(request.getParameter("email"));
            student.setPassword(request.getParameter("password"));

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

            // Create DAO Object
            dao = new StudentDAO();

            // Save Student
            boolean status = dao.saveStudent(student);

            if (status) {

                dao.commit();

                // Set Success Message in Session
                HttpSession session = request.getSession();

                session.setAttribute("registrationMessage",
                        "Student registered successfully!");

                // Redirect to Registration Page
                response.sendRedirect("studentregister.jsp");
                return;

            } else {

                dao.rollback();

                request.setAttribute("status",
                        "Student registration failed! Please try again.");

                request.getRequestDispatcher("studentregister.jsp")
                        .forward(request, response);
                return;
            }

        } catch (NumberFormatException e) {

            if (dao != null) {
                dao.rollback();
            }

            request.setAttribute("status",
                    "Please enter valid Age and Marks.");

            request.getRequestDispatcher("studentregister.jsp")
                    .forward(request, response);

        } finally {

            if (dao != null) {
                dao.closeConnection();
            }
        }
    }
}
