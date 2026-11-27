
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

@WebServlet("/editRecruiter")
public class EditRecruiterServlet extends HttpServlet {

    // Open Edit Profile Page
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"recruiter".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        Recruiter recruiter =
                (Recruiter) session.getAttribute("recruiter");

        if (recruiter == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.setAttribute("recruiter", recruiter);

        request.getRequestDispatcher("editrecruiter.jsp")
                .forward(request, response);
    }

    // Update Recruiter Details
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"recruiter".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        Recruiter oldRecruiter =
                (Recruiter) session.getAttribute("recruiter");

        if (oldRecruiter == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Recruiter recruiter = new Recruiter();

        recruiter.setId(oldRecruiter.getId());
        recruiter.setEmail(oldRecruiter.getEmail());
        recruiter.setPassword(oldRecruiter.getPassword());

        recruiter.setCompanyName(request.getParameter("companyName"));
        recruiter.setHrName(request.getParameter("hrName"));
        recruiter.setMobile(request.getParameter("mobile"));
        recruiter.setLocation(request.getParameter("location"));

        RecruiterDAO dao = new RecruiterDAO();

        try {
            boolean status = dao.updateRecruiter(recruiter);

            if (status) {

                dao.commit();

                session.setAttribute("recruiter", recruiter);

                session.setAttribute("updateMessage",
                        "Recruiter details updated successfully!");

                response.sendRedirect("recruiter.jsp");

            } else {

                dao.rollback();

                request.setAttribute("status",
                        "Recruiter details update failed!");

                request.setAttribute("recruiter", recruiter);

                request.getRequestDispatcher("editrecruiter.jsp")
                        .forward(request, response);
            }

        } finally {
            dao.closeConnection();
        }
    }
}
