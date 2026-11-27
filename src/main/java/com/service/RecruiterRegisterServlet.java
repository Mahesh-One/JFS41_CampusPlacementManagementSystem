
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

@WebServlet("/recruiterRegister")
public class RecruiterRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        RecruiterDAO dao = null;

        try {

            // Create Recruiter Object
            Recruiter recruiter = new Recruiter();

            recruiter.setCompanyName(
                    request.getParameter("companyName"));

            recruiter.setEmail(
                    request.getParameter("email"));

            recruiter.setPassword(
                    request.getParameter("password"));

            recruiter.setHrName(
                    request.getParameter("hrName"));

            recruiter.setMobile(
                    request.getParameter("mobile"));

            recruiter.setLocation(
                    request.getParameter("location"));

            // Create DAO Object
            dao = new RecruiterDAO();

            // Save Recruiter
            boolean status = dao.saveRecruiter(recruiter);

            if (status) {

                dao.commit();

                // Store Success Message in Session
                HttpSession session = request.getSession();

                session.setAttribute("recruiterRegistrationMessage",
                        "Recruiter registered successfully!");

                // Redirect to Recruiter Registration Page
                response.sendRedirect("recruiterregister.jsp");
                return;

            } else {

                dao.rollback();

                request.setAttribute("status",
                        "Error in recruiter registration. Please try again.");

                request.getRequestDispatcher("recruiterregister.jsp")
                        .forward(request, response);

                return;
            }

        } finally {

            if (dao != null) {
                dao.closeConnection();
            }
        }
    }
}
