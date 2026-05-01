<%-- 
    Document   : order-detail
    Created on : Oct 25, 2025
    Updated on : Nov 26, 2025 (Fix payment 0đ)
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
    <title>Chi Tiết Đơn Hàng - Skincare Shop</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #f5f5f5; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #e89ba7; border-bottom: 3px solid #e89ba7; padding-bottom: 15px; margin-bottom: 30px; }
        .order-header { background: #f9f9f9; padding: 20px; border-radius: 8px; margin-bottom: 30px; border: 1px solid #ddd; }
        .order-info { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; margin-bottom: 15px; }
        .info-item { display: flex; flex-direction: column; }
        .info-label { font-size: 13px; color: #888; margin-bottom: 5px; }
        .info-value { font-size: 15px; color: #333; font-weight: 500; }
        .status { padding: 6px 15px; border-radius: 20px; font-size: 13px; font-weight: bold; display: inline-block; }
        .status-pending { background-color: #fff3cd; color: #856404; }
        .status-processing { background-color: #d1ecf1; color: #0c5460; }
        .status-paid { background-color: #d4edda; color: #155724; }
        .products-table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        .products-table th, .products-table td { padding: 15px; text-align: left; border: 1px solid #ddd; }
        .products-table th { background-color: #e89ba7; color: white; font-weight: bold; }
        .products-table tr:nth-child(even) { background-color: #f9f9f9; }
        .total-section { text-align: right; margin-top: 20px; padding-top: 20px; border-top: 2px solid #e89ba7; }
        .total-amount { font-size: 24px; font-weight: bold; color: #e89ba7; }
        .btn { display: inline-block; padding: 15px 30px; background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%); color: white; text-decoration: none; border-radius: 8px; font-weight: bold; cursor: pointer; transition: all 0.3s ease; border: none; font-size: 16px; }
        .btn:hover { background: linear-gradient(135deg, #c77a85 0%, #a6616e 100%); transform: scale(1.05); }
        .back-link { display: inline-block; margin-top: 30px; color: #e89ba7; text-decoration: none; font-weight: bold; }
        .back-link:hover { text-decoration: underline; }
        .payment-section { background: #fff3cd; padding: 20px; border-radius: 8px; margin-top: 20px; text-align: center; }
        .error-message { text-align: center; padding: 60px 20px; color: #721c24; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📦 Chi Tiết Đơn Hàng</h1>
        
        <%
            // SET UTF-8
            response.setContentType("text/html; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");
            request.setCharacterEncoding("UTF-8");
            
            // Kiểm tra đăng nhập
            User user = (User) session.getAttribute("user");
            
            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            // Lấy order ID từ parameter
            String orderIdParam = request.getParameter("id");
            
            if (orderIdParam == null || orderIdParam.isEmpty()) {
                response.sendRedirect("order.jsp");
                return;
            }
            
            int orderId = Integer.parseInt(orderIdParam);
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                // Kết nối database
                String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;" +
                             "databaseName=skincare_shop1;" +
                             "integratedSecurity=true;" +
                             "encrypt=false;";
                
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                conn = DriverManager.getConnection(url);
                
                // Lấy thông tin đơn hàng
                String sql = "SELECT order_id, total_amount, status, shipping_address, phone, created_at " +
                             "FROM orders " +
                             "WHERE order_id = ? AND user_id = ?";
                
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, orderId);
                pstmt.setInt(2, user.getUserId());
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    double totalAmount = rs.getDouble("total_amount");
                    String status = rs.getString("status");
                    String address = rs.getString("shipping_address");
                    String phone = rs.getString("phone");
                    Timestamp createdAt = rs.getTimestamp("created_at");
                    
                    // Xác định class cho status
                    String statusClass = "status-pending";
                    String statusVN = "Chờ xử lý";
                    boolean isPending = status.equals("Pending");
                    
                    if (status.equals("Processing")) {
                        statusClass = "status-processing";
                        statusVN = "Đang xử lý";
                    } else if (status.equals("Shipped") || status.equals("Delivered") || status.equals("Đã thanh toán")) {
                        statusClass = "status-paid";
                        if (status.equals("Shipped")) statusVN = "Đang giao";
                        else if (status.equals("Delivered")) statusVN = "Đã giao";
                        else statusVN = "Đã thanh toán";
                        
                        // Nếu đã thanh toán thì không hiện nút pending nữa
                        if (status.equals("Đã thanh toán")) isPending = false;
                    }
        %>
        
        <div class="order-header">
            <h2 style="color: #333; margin-bottom: 15px;">Đơn Hàng #<%= orderId %></h2>
            <div class="order-info">
                <div class="info-item">
                    <div class="info-label">📅 Ngày đặt hàng</div>
                    <div class="info-value"><%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(createdAt) %></div>
                </div>
                <div class="info-item">
                    <div class="info-label">🏷️ Trạng thái</div>
                    <div class="info-value"><span class="status <%= statusClass %>"><%= statusVN %></span></div>
                </div>
                <div class="info-item">
                    <div class="info-label">📍 Địa chỉ giao hàng</div>
                    <div class="info-value"><%= address != null ? address : "Chưa cập nhật" %></div>
                </div>
                <div class="info-item">
                    <div class="info-label">📞 Số điện thoại</div>
                    <div class="info-value"><%= phone != null ? phone : "Chưa cập nhật" %></div>
                </div>
            </div>
        </div>
        
        <h3 style="margin-bottom: 15px; color: #333;">📋 Sản Phẩm Trong Đơn</h3>
        <table class="products-table">
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Số lượng</th>
                    <th>Đơn giá</th>
                    <th>Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <%
                    rs.close();
                    pstmt.close();
                    
                    // Lấy chi tiết sản phẩm trong đơn hàng
                    sql = "SELECT od.quantity, od.price, p.product_name " +
                          "FROM order_details od " +
                          "JOIN products p ON od.product_id = p.product_id " +
                          "WHERE od.order_id = ?";
                    
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, orderId);
                    rs = pstmt.executeQuery();
                    
                    while (rs.next()) {
                        String productName = rs.getString("product_name");
                        int quantity = rs.getInt("quantity");
                        double price = rs.getDouble("price");
                        double subtotal = quantity * price;
                %>
                    <tr>
                        <td><%= productName %></td>
                        <td><%= quantity %></td>
                        <td><%= String.format("%,.0f", price) %>đ</td>
                        <td><%= String.format("%,.0f", subtotal) %>đ</td>
                    </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        
        <div class="total-section">
            <p style="font-size: 18px; margin-bottom: 10px; color: #666;">Tổng cộng</p>
            <div class="total-amount"><%= String.format("%,.0f", totalAmount) %>đ</div>
        </div>
        
        <% if (isPending) { %>
            <div class="payment-section">
                <h3 style="color: #856404; margin-bottom: 15px;">⚠️ Đơn hàng chưa thanh toán</h3>
                <p style="margin-bottom: 20px;">Vui lòng xác nhận thanh toán để hoàn tất đơn hàng.</p>
                
                <%-- FORM ĐÃ SỬA: Trỏ sang payment.jsp và gửi kèm TotalAmount --%>
                <form action="payment.jsp" method="post" style="display: inline;">
                    <input type="hidden" name="orderId" value="<%= orderId %>">
                    <input type="hidden" name="totalAmount" value="<%= totalAmount %>">
                    <button type="submit" class="btn">💳 Xác Nhận Thanh Toán</button>
                </form>
                
            </div>
        <% } else { %>
            <div class="payment-section" style="background: #d4edda;">
                <h3 style="color: #155724; margin-bottom: 10px;">✅ Đơn hàng đã được thanh toán</h3>
                <p style="color: #155724;">Cảm ơn bạn đã mua hàng!</p>
            </div>
        <% } %>
        
        <%
                } else {
        %>
            <div class="error-message">
                <h2>❌ Không tìm thấy đơn hàng!</h2>
                <p>Đơn hàng không tồn tại hoặc bạn không có quyền truy cập.</p>
            </div>
        <%
                }
                
            } catch (Exception e) {
        %>
            <div class="error-message">
                <h2>❌ Lỗi kết nối database!</h2>
                <p><%= e.getMessage() %></p>
            </div>
        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {}
            }
        %>
        
        <a href="order.jsp" class="back-link">← Quay lại danh sách đơn hàng</a>
    </div>
</body>
</html>