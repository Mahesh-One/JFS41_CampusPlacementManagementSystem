
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.Admin;

public class AdminDAO {

    public Admin loginAdmin(String email, String password) {

        Admin admin = null;

        String sql = "SELECT * FROM admin WHERE email=? AND password=?";

        try (Connection connection = ConnectionManager.getConnection()) {

            if (connection == null) {
                System.out.println("Database connection failed!");
                return null;
            }

            try (PreparedStatement ps = connection.prepareStatement(sql)) {

                ps.setString(1, email);
                ps.setString(2, password);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        admin = new Admin();

                        admin.setId(rs.getInt("id"));
                        admin.setEmail(rs.getString("email"));
                        admin.setPassword(rs.getString("password"));
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return admin;
    }
}
