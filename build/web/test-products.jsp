<%-- 
    Document   : test-products
    Created on : Oct 25, 2025, 7:24:39 AM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Database - Debug Page</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
            border-bottom: 3px solid #e89ba7;
            padding-bottom: 10px;
        }
        .status {
            padding: 15px;
            margin: 20px 0;
            border-radius: 5px;
            font-weight: bold;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #e89ba7;
            color: white;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .stat-box {
            display: inline-block;
            padding: 20px 40px;
            margin: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 10px;
            text-align: center;
        }
        .stat-number {
            font-size: 48px;
            font-weight: bold;
        }
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔍 TEST DATABASE CONNECTION</h1>
        
        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            int productCount = 0;
            
            try {
                // ===== BƯỚC 4: SỬA CONNECTION STRING =====
                // OLD (Windows Auth - Lỗi):
                // String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop;integratedSecurity=true;encrypt=false;";
                
                // NEW (SQL Server Auth - OK):
                String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;";
                
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                conn = DriverManager.getConnection(url);
                
                // Đếm số sản phẩm
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT COUNT(*) as total FROM products");
                
                if (rs.next()) {
                    productCount = rs.getInt("total");
                }
        %>
        
        <div class="status success">
            ✓ KẾT NỐI DATABASE THÀNH CÔNG!
        </div>
        
        <div class="stat-box">
            <div class="stat-label">TỔNG SẢN PHẨM</div>
            <div class="stat-number"><%= productCount %></div>
        </div>
        
        <% if (productCount > 0) { %>
            <h2>📋 DANH SÁCH SẢN PHẨM</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Tên sản phẩm</th>
                        <th>Danh mục</th>
                        <th>Giá</th>
                        <th>Giảm giá</th>
                        <th>Tồn kho</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        ResultSet products = stmt.executeQuery(
                            "SELECT p.product_id, p.product_name, c.category_name, p.price, p.discount_price, p.stock_quantity " +
                            "FROM products p " +
                            "LEFT JOIN categories c ON p.category_id = c.category_id " +
                            "ORDER BY p.product_id"
                        );
                        
                        while (products.next()) {
                    %>
                        <tr>
                            <td><%= products.getInt("product_id") %></td>
                            <td><%= products.getString("product_name") %></td>
                            <td><%= products.getString("category_name") != null ? products.getString("category_name") : "N/A" %></td>
                            <td><%= String.format("%,.0f", products.getDouble("price")) %>đ</td>
                            <td>
                                <% 
                                    double discountPrice = products.getDouble("discount_price");
                                    if (!products.wasNull()) {
                                %>
                                    <%= String.format("%,.0f", discountPrice) %>đ
                                <% } else { %>
                                    -
                                <% } %>
                            </td>
                            <td><%= products.getInt("stock_quantity") %></td>
                        </tr>
                    <%
                        }
                        products.close();
                    %>
                </tbody>
            </table>
        <% } else { %>
            <div class="status error">
                ✗ DATABASE KHÔNG CÓ SẢN PHẨM!
            </div>
            <div class="status info">
                💡 Chạy lại SQL script để insert dữ liệu
            </div>
        <% } %>
        
        <%
            } catch (Exception e) {
        %>
            <div class="status error">
                ✗ LỖI KẾT NỐI DATABASE!
            </div>
            <div class="status info">
                <strong>Chi tiết lỗi:</strong><br>
                <%= e.getClass().getName() %><br>
                <%= e.getMessage() %>
            </div>
            <pre style="background: #f5f5f5; padding: 15px; border-radius: 5px; overflow: auto;">
<%= e.toString() %>
            </pre>
        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    // Ignore
                }
            }
        %>
        
        <hr style="margin: 30px 0;">
        <div style="text-align: center; color: #666;">
            <p>✓ Nếu thấy dữ liệu → Database OK!</p>
            <p>✗ Nếu không có → Chạy lại SQL script</p>
            <br>
            <a href="index.jsp" style="color: #e89ba7; text-decoration: none; font-weight: bold;">← Quay lại trang chủ</a>
        </div>
    </div>
</body>
</html>


