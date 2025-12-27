package com.profile;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // JavaDB (Derby) Connection Settings
    private static final String DRIVER = "org.apache.derby.jdbc.ClientDriver";
    private static final String URL = "jdbc:derby://localhost:1527/student_profiles";
    private static final String USER = "app";
    private static final String PASSWORD = "app";
    
    static {
        try {
            // Load the Derby JDBC driver when class is loaded
            Class.forName(DRIVER);
            System.out.println("✅ Derby JDBC Driver loaded successfully");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ Failed to load Derby JDBC Driver");
            e.printStackTrace();
        }
    }
    
    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ Connected to JavaDB database: student_profiles");
            return conn;
        } catch (SQLException e) {
            System.out.println("❌ Connection failed to: " + URL);
            throw e;
        }
    }
    
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("✅ Database connection closed");
            } catch (SQLException e) {
                System.out.println("❌ Error closing connection");
                e.printStackTrace();
            }
        }
    }
}