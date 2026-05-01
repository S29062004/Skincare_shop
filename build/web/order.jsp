<%-- 
    Document   : order
    Created on : Oct 25, 2025, 9:15:49 AM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, model.User" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn Hàng Của Tôi - Skincare Shop</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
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
            color: #e89ba7;
            border-bottom: 3px solid #e89ba7;
            padding-bottom: 15px;
            margin-bottom: 30px;
        }
        .login-required {
            text-align: center;
            padding: 60px 20px;
        }
        .login-required h2 {
            color: #e89ba7;
            margin-bottom: 20px;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            background: linear-gradient(135deg, #c77a85 0%, #a6616e 100%);
            transform: scale(1.05);
        }
        .order-card {
            background: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            transition: box-shadow 0.3s ease;
        }
        .order-card:hover {
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e89ba7;
        }
        .order-id {
            font-size: 18px;
            font-weight: bold;
            color: #333;
        }
        .order-date {
            color: #666;
            font-size: 14px;
        }
        .order-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 15px;
        }
        .info-item {
            display: flex;
            flex-direction: column;
        }
        .info-label {
            font-size: 13px;
            color: #888;
            margin-bottom: 5px;
        }
        .info-value {
            font-size: 15px;
            color: #333;
            font-weight: 500;
        }
        .order-total {
            font-size: 20px;
            font-weight: bold;
            color: #e89ba7;
            text-align: right;
        }
        .status {
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
            display: inline-block;
        }
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        .status-processing {
            background-color: #d1ecf1;
            color: #0c5460;
        }
        .status-shipped {
            background-color: #d4edda;
            color: #155724;
        }
        .status-delivered {
            background-color: #d4edda;
            color: #155724;
        }
        .status-cancelled {
            background-color: #f8d7da;
            color: #721c24;
        }
        .no-orders {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        .no-orders h2 {
            color: #e89ba7;
            margin-bottom: 15px;
        }
        .back-link {
            display: inline-block;
            margin-top: 30px;
            color: #e89ba7;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .btn-view-details {
            padding: 8px 20px;
            background: transparent;
            border: 2px solid #e89ba7;
            color: #e89ba7;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        .btn-view-details:hover {
            background: #e89ba7;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📦 Đơn Hàng Của Tôi</h1>
        
        <%
            // SET UTF-8
            response.setContentType("text/html; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");
            request.setCharacterEncoding("UTF-8");
            
            // Kiểm tra đăng nhập
            User user = (User) session.getAttribute("user");
            
            if (user == null) {
        %>
            <div class="login-required">
                <h2>⚠️ Bạn cần đăng nhập để xem đơn hàng</h2>
                <p style="margin: 20px 0; color: #666;">
                    Vui lòng đăng nhập để theo dõi trạng thái đơn hàng của bạn.
                </p>
                <a href="login.jsp" class="btn">Đăng Nhập Ngay</a>
            </div>
        <%
            } else {
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                
                try {
                    // Kết nối database
                    // NEW - Windows Authentication
            String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;" +
             "databaseName=skincare_shop1;" +
             "integratedSecurity=true;" +
             "encrypt=false;";

                    
                    Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                    conn = DriverManager.getConnection(url);
                    
                    // Lấy danh sách đơn hàng
                    String sql = "SELECT order_id, total_amount, status, shipping_address, phone, created_at " +
                                 "FROM orders " +
                                 "WHERE user_id = ? " +
                                 "ORDER BY created_at DESC";
                    
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, user.getUserId());
                    rs = pstmt.executeQuery();
                    
                    boolean hasOrders = false;
                    
                    while (rs.next()) {
                        hasOrders = true;
                        int orderId = rs.getInt("order_id");
                        double totalAmount = rs.getDouble("total_amount");
                        String status = rs.getString("status");
                        String address = rs.getString("shipping_address");
                        String phone = rs.getString("phone");
                        Timestamp createdAt = rs.getTimestamp("created_at");
                        
                        // Xác định class cho status
                        String statusClass = "status-pending";
                        if (status.equals("Processing")) statusClass = "status-processing";
                        else if (status.equals("Shipped")) statusClass = "status-shipped";
                        else if (status.equals("Delivered")) statusClass = "status-delivered";
                        else if (status.equals("Cancelled")) statusClass = "status-cancelled";
                        
                        // Chuyển status sang tiếng Việt
                        String statusVN = status;
                        if (status.equals("Pending")) statusVN = "Chờ xử lý";
                        else if (status.equals("Processing")) statusVN = "Đang xử lý";
                        else if (status.equals("Shipped")) statusVN = "Đang giao";
                        else if (status.equals("Delivered")) statusVN = "Đã giao";
                        else if (status.equals("Cancelled")) statusVN = "Đã hủy";
        %>
                    <div class="order-card">
                        <div class="order-header">
                            <div>
                                <div class="order-id">Đơn Hàng #<%= orderId %></div>
                                <div class="order-date">
                                    📅 <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(createdAt) %>
                                </div>
                            </div>
                            <span class="status <%= statusClass %>"><%= statusVN %></span>
                        </div>
                        
                        <div class="order-info">
                            <div class="info-item">
                                <div class="info-label">📍 Địa chỉ giao hàng</div>
                                <div class="info-value"><%= address != null ? address : "Chưa cập nhật" %></div>
                            </div>
                            <div class="info-item">
                                <div class="info-label">📞 Số điện thoại</div>
                                <div class="info-value"><%= phone != null ? phone : "Chưa cập nhật" %></div>
                            </div>
                        </div>
                        
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px; padding-top: 15px; border-top: 1px solid #ddd;">
                            <div class="order-total">
                                Tổng tiền: <%= String.format("%,.0f", totalAmount) %>đ
                            </div>
                            <a href="order-detail.jsp?id=<%= orderId %>" class="btn-view-details">
                                Xem Chi Tiết
                            </a>
                        </div>
                    </div>
        <%
                    }
                    
                    if (!hasOrders) {
        %>
            <div class="no-orders">
                <h2>📭 Bạn chưa có đơn hàng nào</h2>
                <p>Hãy khám phá và mua sắm những sản phẩm yêu thích!</p>
                <a href="products.jsp" class="btn" style="margin-top: 20px;">Mua Sắm Ngay</a>
            </div>
        <%
                    }
                    
                } catch (Exception e) {
        %>
            <div class="no-orders">
                <h2>❌ Lỗi kết nối database!</h2>
                <p style="color: #721c24;"><%= e.getMessage() %></p>
            </div>
        <%
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                        if (conn != null) conn.close();
                    } catch (SQLException e) {}
                }
            }
        %>
        
        <a href="index.jsp" class="back-link">← Quay lại trang chủ</a>
    </div>
</body>
</html>

