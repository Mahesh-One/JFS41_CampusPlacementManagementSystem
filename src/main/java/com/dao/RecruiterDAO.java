
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Recruiter;

public class RecruiterDAO {

    private Connection connection;

    // Constructor
    public RecruiterDAO() {
        connection = ConnectionManager.getConnection();
    }

    // 1. Save Recruiter
    public boolean saveRecruiter(Recruiter recruiter) {

        boolean status = false;

        try {
            String sql = "INSERT INTO recruiters "
                    + "(companyName, email, password, hrName, mobile, location) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, recruiter.getCompanyName());
            ps.setString(2, recruiter.getEmail());
            ps.setString(3, recruiter.getPassword());
            ps.setString(4, recruiter.getHrName());
            ps.setString(5, recruiter.getMobile());
            ps.setString(6, recruiter.getLocation());

            int result = ps.executeUpdate();

            if (result > 0) {
                status = true;
            }

            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // 2. Fetch All Recruiters
    public List<Recruiter> fetchAllRecruiters() {

        List<Recruiter> recruiters = new ArrayList<Recruiter>();

        try {
            String sql = "SELECT * FROM recruiters";

            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Recruiter recruiter = new Recruiter();

                recruiter.setId(rs.getInt("id"));
                recruiter.setCompanyName(rs.getString("companyName"));
                recruiter.setEmail(rs.getString("email"));
                recruiter.setHrName(rs.getString("hrName"));
                recruiter.setMobile(rs.getString("mobile"));
                recruiter.setLocation(rs.getString("location"));

                recruiters.add(recruiter);
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return recruiters;
    }

    // 3. Recruiter Login
    public Recruiter loginRecruiter(String email, String password) {

        Recruiter recruiter = null;

        try {
            String sql = "SELECT * FROM recruiters WHERE email=? AND password=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                recruiter = new Recruiter();

                recruiter.setId(rs.getInt("id"));
                recruiter.setCompanyName(rs.getString("companyName"));
                recruiter.setEmail(rs.getString("email"));
                recruiter.setPassword(rs.getString("password"));
                recruiter.setHrName(rs.getString("hrName"));
                recruiter.setMobile(rs.getString("mobile"));
                recruiter.setLocation(rs.getString("location"));
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return recruiter;
    }

    // 4. Update Recruiter Details
    public boolean updateRecruiter(Recruiter recruiter) {

        boolean status = false;

        try {
            String sql = "UPDATE recruiters SET companyName=?, "
                    + "hrName=?, mobile=?, location=? WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, recruiter.getCompanyName());
            ps.setString(2, recruiter.getHrName());
            ps.setString(3, recruiter.getMobile());
            ps.setString(4, recruiter.getLocation());
            ps.setInt(5, recruiter.getId());

            int result = ps.executeUpdate();

            if (result > 0) {
                status = true;
            }

            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // 5. Search Recruiter By Email
    public Recruiter searchRecruiterByEmail(String email) {

        Recruiter recruiter = null;

        try {
            String sql = "SELECT * FROM recruiters WHERE email=?";

            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                recruiter = new Recruiter();

                recruiter.setId(rs.getInt("id"));
                recruiter.setCompanyName(rs.getString("companyName"));
                recruiter.setEmail(rs.getString("email"));
                recruiter.setHrName(rs.getString("hrName"));
                recruiter.setMobile(rs.getString("mobile"));
                recruiter.setLocation(rs.getString("location"));
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return recruiter;
    }

    // 6. Delete Recruiter By ID
    public boolean deleteRecruiter(int id) {

        boolean status = false;

        try {
            String sql = "DELETE FROM recruiters WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, id);

            int result = ps.executeUpdate();

            if (result > 0) {
                status = true;
            }

            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // 7. Commit Transaction
    public void commit() {

        try {
            if (connection != null) {
                connection.commit();
                connection.close();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 8. Rollback Transaction
    public void rollback() {

        try {
            if (connection != null) {
                connection.rollback();
                connection.close();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 9. Close Database Connection
    public void closeConnection() {

        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
