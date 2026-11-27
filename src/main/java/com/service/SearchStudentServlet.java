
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

@WebServlet("/searchStudent")
public class SearchStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check Admin Login
        if (session == null ||
                !"admin".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        StudentDAO dao = null;

        try {

            // Get Student ID
            int id = Integer.parseInt(request.getParameter("id"));

            dao = new StudentDAO();

            // Search Student
            Student student = dao.searchStudentById(id);

            if (student != null) {

                request.setAttribute("student", student);

            } else {

                request.setAttribute("status",
                        "Student not found!");

            }

        } catch (NumberFormatException e) {

            request.setAttribute("status",
                    "Please enter a valid Student ID.");

        } finally {

            if (dao != null) {
                dao.closeConnection();
            }
        }

        // Forward to Search Student Page
        request.getRequestDispatcher("searchstudent.jsp")
                .forward(request, response);
    }
}
