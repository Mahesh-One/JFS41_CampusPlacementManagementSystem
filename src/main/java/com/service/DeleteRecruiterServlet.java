
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.RecruiterDAO;

@WebServlet("/deleteRecruiter")
public class DeleteRecruiterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Check Admin Session
        HttpSession session = request.getSession(false);

        if (session == null ||
                !"admin".equals(session.getAttribute("role"))) {

            response.sendRedirect("login.jsp");
            return;
        }

        RecruiterDAO dao = new RecruiterDAO();

        try {

            // Get Recruiter ID
            int id = Integer.parseInt(request.getParameter("id"));

            // Delete Recruiter
            boolean status = dao.deleteRecruiter(id);

            if (status) {

                dao.commit();

                session.setAttribute("message",
                        "Recruiter deleted successfully!");

            } else {

                dao.rollback();

                session.setAttribute("message",
                        "Recruiter deletion failed!");
            }

        } catch (NumberFormatException e) {

            dao.rollback();

            session.setAttribute("message",
                    "Invalid Recruiter ID!");

        } finally {

            dao.closeConnection();
        }

        // Redirect to Recruiter List
        response.sendRedirect("allRecruiters");
    }
}
