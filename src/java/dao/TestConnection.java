/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.*;
/**
 *
 * @author cps
 */
public class TestConnection {
 
  public static void main(String[] args) {
        String url = "jdbc:sqlserver://DESKTOP-OTV9FTG:1433;" +
                     "databaseName=skincare_shop1;" +
                     "integratedSecurity=true;" +
                     "encrypt=false;";
        
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            Connection conn = DriverManager.getConnection(url);
            
            System.out.println("✓ Windows Authentication OK!");
            System.out.println("User: " + conn.getMetaData().getUserName());
            
            conn.close();
        } catch (Exception e) {
            System.err.println("✗ Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}


