package com.courseman.util;

import com.courseman.dao.UserDAO;
import com.courseman.model.User;

public class TestDB {
    public static void main(String[] args) {
        System.out.println("--- Testing UserDAO Logic ---");
        UserDAO dao = new UserDAO();

        // 1. Test Login (Admin)
        System.out.println("Test 1: Login 'admin'");
        User admin = dao.validate("admin", "admin123");
        if (admin != null) {
            System.out.println("✅ Login Success: " + admin.getFullName() + " (" + admin.getRole() + ")");
        } else {
            System.err.println("❌ Login Failed for 'admin'");
        }

        // 2. Test Registration
        System.out.println("\nTest 2: Register 'test_user'");
        // Delete if exists first to make test repeatable
        try {
            java.sql.Connection conn = DBConnection.getConnection();
            java.sql.PreparedStatement ps = conn.prepareStatement("DELETE FROM users WHERE username = ?");
            ps.setString(1, "test_user");
            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        User newUser = new User("test_user", "pass123", "STUDENT", "Test Student");
        if (dao.register(newUser)) {
            System.out.println("✅ Registration Success");
        } else {
            System.err.println("❌ Registration Failed");
        }

        // 3. Test Login (New User)
        System.out.println("\nTest 3: Login 'test_user'");
        User testUser = dao.validate("test_user", "pass123");
        if (testUser != null) {
            System.out.println("✅ Login Success: " + testUser.getFullName());
        } else {
            System.err.println("❌ Login Failed for 'test_user'");
        }

        System.out.println("--- Test Finished ---");
    }
}
