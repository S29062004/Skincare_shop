    /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;
import dao.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
/**
 *
 * @author cps
 */
public class OrderDAO {
     public int createOrder(int userId, double totalAmount, String shippingAddress, String phone) {
        String sql = "INSERT INTO orders (user_id, total_amount, shipping_address, phone, status) " +
                     "VALUES (?, ?, ?, ?, 'Pending')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, userId);
            pstmt.setDouble(2, totalAmount);
            pstmt.setString(3, shippingAddress);
            pstmt.setString(4, phone);
            
            int rowsAffected = pstmt.executeUpdate();
            
            if (rowsAffected > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }
    
    public boolean addOrderDetail(int orderId, int productId, int quantity, double price) {
        String sql = "INSERT INTO order_details (order_id, product_id, quantity, price) " +
                     "VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, orderId);
            pstmt.setInt(2, productId);
            pstmt.setInt(3, quantity);
            pstmt.setDouble(4, price);
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateProductStock(int productId, int quantity) {
        String sql = "UPDATE products SET stock_quantity = stock_quantity - ? " +
                     "WHERE product_id = ? AND stock_quantity >= ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, quantity);
            pstmt.setInt(2, productId);
            pstmt.setInt(3, quantity);
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    // Thêm vào file util/OrderDAO.java

public List<Map<String, Object>> getTopCustomers(int limit) {
    List<Map<String, Object>> list = new ArrayList<>();
    // SQL Server query: Lấy tên, email, số đơn hàng và tổng tiền
    String sql = "SELECT TOP " + limit + " u.full_name, u.email, " +
                 "COUNT(o.order_id) as total_orders, " +
                 "SUM(o.total_amount) as total_spent " +
                 "FROM orders o " +
                 "JOIN users u ON o.user_id = u.user_id " +
                 "GROUP BY u.full_name, u.email " +
                 "ORDER BY total_spent DESC";
                 
    try (Connection conn = DBConnection.getConnection();
         Statement ps = conn.createStatement();
         ResultSet rs = ps.executeQuery(sql)) {
         
        while (rs.next()) {
            Map<String, Object> map = new HashMap<>();
            map.put("name", rs.getString("full_name"));
            map.put("email", rs.getString("email"));
            map.put("order_count", rs.getInt("total_orders"));
            map.put("total_spent", rs.getDouble("total_spent"));
            list.add(map);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
}
