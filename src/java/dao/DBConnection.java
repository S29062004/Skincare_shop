/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
/**
 *
 * @author cps
 */
public class DBConnection {
 
    // Thông tin kết nối SQL Server - Windows Authentication
    private static final String URL = "jdbc:sqlserver://DESKTOP-OTV9FTG:1433;" +
                                      "databaseName=skincare_shop1;" +
                                      "integratedSecurity=true;" +
                                      "encrypt=false;" +
                                      "trustServerCertificate=true;";
    
    // Lấy Connection
    public static Connection getConnection() throws SQLException {
        try {
            // Load JDBC Driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            
            // Set java.library.path (nếu cần)
            System.setProperty("java.library.path", "C:\\Windows\\System32");
            
            return DriverManager.getConnection(URL);
            
        } catch (ClassNotFoundException e) {
            throw new SQLException("SQL Server JDBC Driver not found!", e);
        }
    }
    
    // Test connection
    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println("✓ Kết nối thành công!");
            System.out.println("Database: " + conn.getCatalog());
            System.out.println("User: " + conn.getMetaData().getUserName());
        } catch (SQLException e) {
            System.err.println("✗ Kết nối thất bại!");
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}


