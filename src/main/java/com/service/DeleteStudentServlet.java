
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {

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

        StudentDAO dao = new StudentDAO();

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            boolean status = dao.deleteStudent(id);

            if (status) {
                dao.commit();
                session.setAttribute("message",
                        "Student deleted successfully!");
            } else {
                dao.rollback();
                session.setAttribute("message",
                        "Student deletion failed!");
            }

        } catch (NumberFormatException e) {

            dao.rollback();
            session.setAttribute("message",
                    "Invalid Student ID!");

        } finally {
            dao.closeConnection();
        }

        response.sendRedirect("allStudents");
    }
}
