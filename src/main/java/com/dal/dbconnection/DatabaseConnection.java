package com.dal.dbconnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    // Step 1: Create a private static instance of the class
    private static DatabaseConnection instance;
    private Connection connection;

    // Step 2: Define database credentials
    private static final String URL = "jdbc:mysql://localhost:3306/meeting";
    private static final String USER = "root";
    private static final String PASSWORD = "Venkat@123";

    // Step 3: Private constructor to prevent instantiation
    private DatabaseConnection() {
        try {
            // Load the JDBC driver (optional for modern JDBC)
        	 Class.forName("com.mysql.cj.jdbc.Driver");
            // Establish the connection
            this.connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Failed to connect to the database!");
        }
    }

    // Step 4: Public method to provide access to the instance
    public static DatabaseConnection getInstance() {
        if (instance == null) {
            synchronized (DatabaseConnection.class) {
                if (instance == null) {
                    instance = new DatabaseConnection();
                }
            }
        }
        return instance;
    }

    // Step 5: Method to get the connection
    public Connection getConnection() {
        return connection;
    }
}
