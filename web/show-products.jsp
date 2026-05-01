<%-- 
    Document   : show-products
    Created on : Oct 25, 2025, 7:39:16 AM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Sản Phẩm</title>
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
        .header {
            background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%);
            color: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .header h1 {
            font-size: 36px;
            margin-bottom: 10px;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
        }
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            padding: 20px 0;
        }
        .product-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .product-image {
            width: 100%;
            height: 200px;
            background: linear-gradient(135deg, #e89ba7 0%, #f5c9ce 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 48px;
            font-weight: bold;
            position: relative;
        }
        .badge {
            position: absolute;
            top: 10px;
            right: 10px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            color: white;
        }
        .badge-new {
            background-color: #28a745;
        }
        .badge-sale {
            background-color: #dc3545;
        }
        .product-info {
            padding: 20px;
        }
        .product-name {
            font-size: 16px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
            height: 45px;
            overflow: hidden;
        }
        .product-category {
            font-size: 13px;
            color: #888;
            margin-bottom: 12px;
        }
        .product-price {
            margin-bottom: 15px;
        }
        .price {
            font-size: 20px;
            font-weight: bold;
            color: #e89ba7;
        }
        .price-old {
            font-size: 14px;
            text-decoration: line-through;
            color: #999;
            margin-right: 8px;
        }
        .discount {
            display: inline-block;
            background-color: #ff4444;
            color: white;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            margin-left: 5px;
        }
        .product-stock {
            font-size: 13px;
            color: #666;
            margin-bottom: 15px;
        }
        .btn-add {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn-add:hover {
            background: linear-gradient(135deg, #c77a85 0%, #a6616e 100%);
            transform: scale(1.02);
        }
        .stats {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .stats h2 {
            color: #e89ba7;
            margin-bottom: 10px;
        }
        .no-products {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .no-products h2 {
            color: #e89ba7;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🛍️ SKINCARE SHOP</h1>
            <p>Danh sách sản phẩm chăm sóc da</p>
        </div>
        
        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            int productCount = 0;
            
            try {
                // Kết nối SQL Server
                 String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;";
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                conn = DriverManager.getConnection(url);
                
                // Đếm số sản phẩm
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT COUNT(*) as total FROM products");
                if (rs.next()) {
                    productCount = rs.getInt("total");
                }
                rs.close();
        %>
        
        <div class="stats">
            <h2>📊 Tổng số sản phẩm: <%= productCount %></h2>
        </div>
        
        <% if (productCount > 0) { %>
            <div class="products-grid">
                <%
                    // Lấy tất cả sản phẩm
                    rs = stmt.executeQuery(
                        "SELECT p.product_id, p.product_name, c.category_name, p.price, p.discount_price, " +
                        "p.stock_quantity, p.is_new, p.is_sale " +
                        "FROM products p " +
                        "LEFT JOIN categories c ON p.category_id = c.category_id " +
                        "ORDER BY p.product_id"
                    );
                    
                    int count = 0;
                    while (rs.next()) {
                        count++;
                        int productId = rs.getInt("product_id");
                        String productName = rs.getString("product_name");
                        String categoryName = rs.getString("category_name");
                        double price = rs.getDouble("price");
                        double discountPrice = rs.getDouble("discount_price");
                        boolean hasDiscount = !rs.wasNull();
                        int stockQuantity = rs.getInt("stock_quantity");
                        boolean isNew = rs.getBoolean("is_new");
                        boolean isSale = rs.getBoolean("is_sale");
                        
                        // Tính % giảm giá
                        int discountPercent = 0;
                        if (hasDiscount) {
                            discountPercent = (int)((price - discountPrice) / price * 100);
                        }
                %>
                    <div class="product-card">
                        <div class="product-image">
                            <%= count %>
                            <% if (isNew) { %>
                                <span class="badge badge-new">MỚI</span>
                            <% } else if (isSale) { %>
                                <span class="badge badge-sale">SALE</span>
                            <% } %>
                        </div>
                        <div class="product-info">
                            <div class="product-name"><%= productName %></div>
                            <div class="product-category">📂 <%= categoryName != null ? categoryName : "Chưa phân loại" %></div>
                            <div class="product-price">
                                <% if (hasDiscount) { %>
                                    <span class="price-old"><%= String.format("%,.0f", price) %>đ</span>
                                    <span class="discount">-<%= discountPercent %>%</span>
                                    <br>
                                    <span class="price"><%= String.format("%,.0f", discountPrice) %>đ</span>
                                <% } else { %>
                                    <span class="price"><%= String.format("%,.0f", price) %>đ</span>
                                <% } %>
                            </div>
                            <div class="product-stock">📦 Còn <%= stockQuantity %> sản phẩm</div>
                            <button class="btn-add" onclick="alert('Sản phẩm ID: <%= productId %>')">
                                🛒 Thêm vào giỏ hàng
                            </button>
                        </div>
                    </div>
                <%
                    }
                %>
            </div>
        <% } else { %>
            <div class="no-products">
                <h2>❌ Chưa có sản phẩm nào!</h2>
                <p>Vui lòng chạy SQL script để thêm dữ liệu vào database.</p>
            </div>
        <% } %>
        
        <%
            } catch (Exception e) {
        %>
            <div class="no-products">
                <h2>❌ Lỗi kết nối database!</h2>
                <p><%= e.getMessage() %></p>
                <pre style="text-align: left; background: #f5f5f5; padding: 15px; border-radius: 5px; margin-top: 15px;">
<%= e.toString() %>
                </pre>
            </div>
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
    </div>
</body>
</html>

