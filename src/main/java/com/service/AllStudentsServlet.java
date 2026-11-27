
package com.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/allStudents")
public class AllStudentsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"admin".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        StudentDAO dao = new StudentDAO();

        try {
            List<Student> students = dao.fetchAllStudents();

            request.setAttribute("students", students);

            request.getRequestDispatcher("viewstudents.jsp")
                    .forward(request, response);

        } finally {
            dao.closeConnection();
        }
    }
}
