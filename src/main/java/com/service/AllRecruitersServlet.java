
package com.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.RecruiterDAO;
import com.model.Recruiter;

@WebServlet("/allRecruiters")
public class AllRecruitersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"admin".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        RecruiterDAO dao = new RecruiterDAO();

        try {
            List<Recruiter> recruiters =
                    dao.fetchAllRecruiters();

            request.setAttribute("recruiters", recruiters);

            request.getRequestDispatcher("viewrecruiters.jsp")
                    .forward(request, response);

        } finally {
            dao.closeConnection();
        }
    }
}
