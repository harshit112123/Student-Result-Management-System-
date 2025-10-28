package project;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * ConnectionProvider class provides database connection for the Student Result Management System
 * This class follows the Singleton pattern to ensure efficient connection management
 * 
 * @author BCA Student
 * @version 1.0
 */
public class ConnectionProvider {

    private static Connection con = null;

    // Database connection parameters
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL = "jdbc:mysql://localhost:3306/project1";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "Abhinav4456@"; // Change this to your MySQL password

    /**
     * Static method to get database connection
     * @return Connection object
     */
    public static Connection getCon() {
        try {
            if (con == null || con.isClosed()) {
                // Load MySQL JDBC driver
                Class.forName(DRIVER);

                // Create connection
                con = DriverManager.getConnection(URL, USERNAME, PASSWORD);

                System.out.println("Database connection established successfully!");
            }
        } catch (Exception e) {
            System.out.println("Error connecting to database: " + e.getMessage());
            e.printStackTrace();
        }
        return con;
    }

    /**
     * Method to close the database connection
     */
    public static void closeCon() {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
                System.out.println("Database connection closed successfully!");
            }
        } catch (Exception e) {
            System.out.println("Error closing database connection: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /**
     * Method to test database connection
     */
    public static boolean testConnection() {
        try {
            Connection testCon = getCon();
            if (testCon != null && !testCon.isClosed()) {
                System.out.println("Database connection test successful!");
                return true;
            }
        } catch (Exception e) {
            System.out.println("Database connection test failed: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
}