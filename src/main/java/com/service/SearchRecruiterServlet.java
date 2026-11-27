
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.RecruiterDAO;
import com.model.Recruiter;

@WebServlet("/searchRecruiter")
public class SearchRecruiterServlet extends HttpServlet {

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

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {

            request.setAttribute("status",
                    "Please enter recruiter email.");

        } else {

            RecruiterDAO dao = new RecruiterDAO();

            Recruiter recruiter =
                    dao.searchRecruiterByEmail(email.trim());

            dao.closeConnection();

            if (recruiter != null) {

                request.setAttribute("recruiter", recruiter);

            } else {

                request.setAttribute("status",
                        "Recruiter not found!");
            }
        }

        request.getRequestDispatcher("searchrecruiter.jsp")
                .forward(request, response);
    }
}
