/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;
import dao.DBConnection;
import model.Product;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author cps
 */
public class ProductDAO {
    // --- MỚI: Đếm tổng số sản phẩm (Dùng để tính số trang) ---
    public int getTotalProducts() {
        String sql = "SELECT COUNT(*) FROM products";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // --- MỚI: Lấy sản phẩm theo trang (Phân trang) ---
    public List<Product> getProductsByPage(int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        // Sử dụng OFFSET - FETCH của SQL Server để phân trang
        String sql = "SELECT p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "ORDER BY p.created_at DESC " +
                     "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            int offset = (pageIndex - 1) * pageSize; // Tính vị trí bắt đầu
            
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractProductFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Giữ nguyên các hàm cũ để tương thích với các chức năng khác
    public List<Product> getAllProducts() {
        return getProductsByPage(1, 1000); // Mặc định lấy nhiều nếu gọi hàm cũ
    }
    
    public Product getProductById(int productId) {
        String sql = "SELECT p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.product_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, productId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) return extractProductFromResultSet(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    
    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.category_id = ? ORDER BY p.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, categoryId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) products.add(extractProductFromResultSet(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return products;
    }
    
    public List<Product> getNewProducts(int limit) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT TOP " + limit + " p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) products.add(extractProductFromResultSet(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return products;
    }
    
    public List<Product> getSaleProducts(int limit) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT TOP " + limit + " p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) products.add(extractProductFromResultSet(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return products;
    }
    
    public List<Product> searchProducts(String keyword) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.*, c.category_name FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.product_name LIKE ? OR p.description LIKE ? " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) products.add(extractProductFromResultSet(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return products;
    }
    
    private Product extractProductFromResultSet(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setProductId(rs.getInt("product_id"));
        product.setProductName(rs.getString("product_name"));
        product.setCategoryId(rs.getInt("category_id"));
        product.setCategoryName(rs.getString("category_name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getDouble("price"));
        double discountPrice = rs.getDouble("discount_price");
        if (!rs.wasNull()) product.setDiscountPrice(discountPrice);
        product.setImageUrl(rs.getString("image_url"));
        product.setStockQuantity(rs.getInt("stock_quantity"));
        product.setNew(rs.getBoolean("is_new"));
        product.setSale(rs.getBoolean("is_sale"));
        product.setCreatedAt(rs.getTimestamp("created_at"));
        return product;
    }
}
