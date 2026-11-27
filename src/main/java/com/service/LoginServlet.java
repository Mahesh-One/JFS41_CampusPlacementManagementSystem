
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AdminDAO;
import com.dao.StudentDAO;
import com.dao.RecruiterDAO;

import com.model.Admin;
import com.model.Student;
import com.model.Recruiter;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // Admin Login
        if ("admin".equals(role)) {

            AdminDAO dao = new AdminDAO();
            Admin admin = dao.loginAdmin(email, password);

            if (admin != null) {

                HttpSession session = request.getSession();
                session.setAttribute("admin", admin);
                session.setAttribute("role", "admin");

                response.sendRedirect("admin.jsp");

            } else {

                request.setAttribute("status",
                        "Invalid Admin Email or Password");

                request.getRequestDispatcher("login.jsp")
                        .forward(request, response);
            }
        }

        // Student Login
        else if ("student".equals(role)) {

            StudentDAO dao = new StudentDAO();
            Student student = dao.loginStudent(email, password);

            dao.closeConnection();

            if (student != null) {

                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                session.setAttribute("role", "student");

                response.sendRedirect("student.jsp");

            } else {

                request.setAttribute("status",
                        "Invalid Student Email or Password");

                request.getRequestDispatcher("login.jsp")
                        .forward(request, response);
            }
        }

        // Recruiter Login
        else if ("recruiter".equals(role)) {

            RecruiterDAO dao = new RecruiterDAO();
            Recruiter recruiter = dao.loginRecruiter(email, password);

            dao.closeConnection();

            if (recruiter != null) {

                HttpSession session = request.getSession();
                session.setAttribute("recruiter", recruiter);
                session.setAttribute("role", "recruiter");

                response.sendRedirect("recruiter.jsp");

            } else {

                request.setAttribute("status",
                        "Invalid Recruiter Email or Password");

                request.getRequestDispatcher("login.jsp")
                        .forward(request, response);
            }
        }

        else {

            request.setAttribute("status",
                    "Please select a valid login role.");

            request.getRequestDispatcher("login.jsp")
                    .forward(request, response);
        }
    }
}
