<%-- 
    Document   : checkout
    Created on : Oct 24, 2025, 11:52:58 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.*, java.text.NumberFormat, java.util.Locale" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán Đơn Hàng - Skincare Shop</title>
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
        }
        h1 {
            color: #e89ba7;
            text-align: center;
            margin-bottom: 30px;
            font-size: 32px;
        }
        .checkout-layout {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 30px;
        }
        .shipping-form {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .order-summary {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            height: fit-content;
            position: sticky;
            top: 20px;
        }
        h2 {
            color: #333;
            margin-bottom: 20px;
            border-bottom: 2px solid #e89ba7;
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        .form-group label span {
            color: #e74c3c;
        }
        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        .form-control:focus {
            outline: none;
            border-color: #e89ba7;
            box-shadow: 0 0 0 3px rgba(232, 155, 167, 0.1);
        }
        textarea.form-control {
            resize: vertical;
            min-height: 100px;
        }
        .cart-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }
        .cart-item:last-child {
            border-bottom: none;
        }
        .item-image {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #e89ba7 0%, #f5c9ce 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
        }
        .item-info {
            flex: 1;
        }
        .item-name {
            font-weight: 500;
            color: #333;
            margin-bottom: 5px;
        }
        .item-quantity {
            font-size: 13px;
            color: #666;
        }
        .item-price {
            font-weight: bold;
            color: #e89ba7;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            color: #666;
        }
        .summary-row.total {
            border-top: 2px solid #e89ba7;
            margin-top: 15px;
            padding-top: 15px;
            font-size: 20px;
            font-weight: bold;
            color: #333;
        }
        .summary-row.total .amount {
            color: #e89ba7;
        }
        .btn-submit {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
        }
        .btn-submit:hover {
            background: linear-gradient(135deg, #c77a85 0%, #a6616e 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(232, 155, 167, 0.4);
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #e89ba7;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 10px;
        }
        .empty-cart h2 {
            color: #e89ba7;
            margin-bottom: 15px;
        }
        .alert {
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
        }
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        @media (max-width: 768px) {
            .checkout-layout {
                grid-template-columns: 1fr;
            }
            .order-summary {
                position: static;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Thanh Toán Đơn Hàng</h1>
        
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
            
            // Lấy giỏ hàng từ session
            @SuppressWarnings("unchecked")
            Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
            
            if (cart == null || cart.isEmpty()) {
        %>
            <div class="empty-cart">
                <h2>🛒 Giỏ hàng trống</h2>
                <p>Vui lòng thêm sản phẩm vào giỏ hàng trước khi thanh toán.</p>
                <a href="products.jsp" class="btn-submit" style="display: inline-block; width: auto; padding: 12px 30px; margin-top: 20px; text-decoration: none;">
                    Mua Sắm Ngay
                </a>
            </div>
        <%
            } else {
                // Tính tổng tiền
                double totalAmount = 0;
                for (CartItem item : cart.values()) {
                    totalAmount += item.getTotalPrice();
                }
                
                NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));
                
                // Hiển thị thông báo lỗi nếu có
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
        %>
            <div class="alert alert-error">
                ❌ <%= errorMessage %>
            </div>
        <%
                }
        %>
        
        <form action="order" method="post" onsubmit="return validateForm()">
            <div class="checkout-layout">
                <!-- FORM THÔNG TIN GIAO HÀNG -->
                <div class="shipping-form">
                    <h2>Thông Tin Giao Hàng</h2>
                    
                    <div class="form-group">
                        <label>Họ và tên <span>*</span></label>
                        <input type="text" name="fullName" class="form-control" 
                               value="<%= user.getFullName() != null ? user.getFullName() : "" %>" 
                               required placeholder="Nhập họ và tên">
                    </div>
                    
                    <div class="form-group">
                        <label>Email <span>*</span></label>
                        <input type="email" name="email" class="form-control" 
                               value="<%= user.getEmail() != null ? user.getEmail() : "" %>" 
                               required placeholder="Nhập email">
                    </div>
                    
                    <div class="form-group">
                        <label>Số điện thoại <span>*</span></label>
                        <input type="tel" name="phone" class="form-control" 
                               required placeholder="Nhập số điện thoại" 
                               pattern="[0-9]{10,11}">
                    </div>
                    
                    <div class="form-group">
                        <label>Địa chỉ giao hàng <span>*</span></label>
                        <textarea name="shippingAddress" class="form-control" 
                                  required placeholder="Nhập địa chỉ chi tiết (số nhà, đường, phường, quận/huyện, tỉnh/thành phố)"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label>Ghi chú (không bắt buộc)</label>
                        <textarea name="note" class="form-control" 
                                  placeholder="Ghi chú cho đơn hàng (thời gian giao hàng, yêu cầu đặc biệt...)"></textarea>
                    </div>
                </div>
                
                <!-- TÓM TẮT ĐƠN HÀNG -->
                <div class="order-summary">
                    <h2>Đơn Hàng Của Bạn</h2>
                    
                    <%
                        for (CartItem item : cart.values()) {
                            Product product = item.getProduct();
                    %>
                        <div class="cart-item">
                            <div class="item-image">
                                <%= item.getQuantity() %>x
                            </div>
                            <div class="item-info">
                                <div class="item-name"><%= product.getProductName() %></div>
                                <div class="item-quantity">Số lượng: <%= item.getQuantity() %></div>
                            </div>
                            <div class="item-price">
                                <%= formatter.format(item.getTotalPrice()) %>đ
                            </div>
                        </div>
                    <%
                        }
                    %>
                    
                    <div style="margin-top: 20px;">
                        <div class="summary-row">
                            <span>Tạm tính</span>
                            <span><%= formatter.format(totalAmount) %>đ</span>
                        </div>
                        <div class="summary-row">
                            <span>Phí vận chuyển</span>
                            <span>Miễn phí</span>
                        </div>
                        <div class="summary-row total">
                            <span>Tổng cộng</span>
                            <span class="amount"><%= formatter.format(totalAmount) %>đ</span>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn-submit">
                        🛒 Đặt Hàng
                    </button>
                    
                    <a href="cart.jsp" class="back-link" style="display: block; text-align: center;">
                        ← Quay lại giỏ hàng
                    </a>
                </div>
            </div>
        </form>
        
        <%
            }
        %>
    </div>
    
    <script>
        function validateForm() {
            const phone = document.querySelector('input[name="phone"]').value;
            const phoneRegex = /^[0-9]{10,11}$/;
            
            if (!phoneRegex.test(phone)) {
                alert('Số điện thoại không hợp lệ! Vui lòng nhập 10-11 số.');
                return false;
            }
            
            return confirm('Xác nhận đặt hàng?');
        }
    </script>
</body>
</html>


