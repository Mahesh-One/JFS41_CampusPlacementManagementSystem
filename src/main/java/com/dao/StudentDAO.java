
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Student;

public class StudentDAO {

    private Connection connection;

    // Constructor
    public StudentDAO() {
        connection = ConnectionManager.getConnection();
    }

    // 1. Save Student
    public boolean saveStudent(Student student) {

        boolean status = false;

        try {
            String sql = "INSERT INTO students "
                    + "(name, email, password, age, gender, mobile, "
                    + "department, address, marks, skills) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, student.getName());
            ps.setString(2, student.getEmail());
            ps.setString(3, student.getPassword());
            ps.setInt(4, student.getAge());
            ps.setString(5, student.getGender());
            ps.setString(6, student.getMobile());
            ps.setString(7, student.getDepartment());
            ps.setString(8, student.getAddress());
            ps.setDouble(9, student.getMarks());
            ps.setString(10, student.getSkills());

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

    // 2. Student Login
    public Student loginStudent(String email, String password) {

        Student student = null;

        try {
            String sql = "SELECT * FROM students WHERE email=? AND password=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setPassword(rs.getString("password"));
                student.setAge(rs.getInt("age"));
                student.setGender(rs.getString("gender"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));
                student.setAddress(rs.getString("address"));
                student.setMarks(rs.getDouble("marks"));
                student.setSkills(rs.getString("skills"));
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return student;
    }

    // 3. Fetch All Students
    public List<Student> fetchAllStudents() {

        List<Student> students = new ArrayList<Student>();

        try {
            String sql = "SELECT * FROM students";

            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Student student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setAge(rs.getInt("age"));
                student.setGender(rs.getString("gender"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));
                student.setAddress(rs.getString("address"));
                student.setMarks(rs.getDouble("marks"));
                student.setSkills(rs.getString("skills"));

                students.add(student);
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return students;
    }

    // 4. Update Student Details
    public boolean updateStudent(Student student) {

        boolean status = false;

        try {
            String sql = "UPDATE students SET name=?, age=?, gender=?, "
                    + "mobile=?, department=?, address=?, marks=?, skills=? "
                    + "WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, student.getName());
            ps.setInt(2, student.getAge());
            ps.setString(3, student.getGender());
            ps.setString(4, student.getMobile());
            ps.setString(5, student.getDepartment());
            ps.setString(6, student.getAddress());
            ps.setDouble(7, student.getMarks());
            ps.setString(8, student.getSkills());
            ps.setInt(9, student.getId());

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

    // 5. Search Student By ID
    public Student searchStudentById(int id) {

        Student student = null;

        try {
            String sql = "SELECT * FROM students WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setAge(rs.getInt("age"));
                student.setGender(rs.getString("gender"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));
                student.setAddress(rs.getString("address"));
                student.setMarks(rs.getDouble("marks"));
                student.setSkills(rs.getString("skills"));
            }

            rs.close();
            ps.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return student;
    }

    // 6. Delete Student By ID
    public boolean deleteStudent(int id) {

        boolean status = false;

        try {
            String sql = "DELETE FROM students WHERE id=?";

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
