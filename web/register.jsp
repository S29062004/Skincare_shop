<%-- 
    Document   : register
    Created on : Oct 24, 2025, 11:53:46 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <div class="auth-container">
            <h1>Đăng ký tài khoản</h1>
            
            <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
            <% if (errorMessage != null) { %>
                <div class="alert alert-error"><%= errorMessage %></div>
            <% } %>
            
            <form action="user" method="post" class="auth-form">
                <input type="hidden" name="action" value="register">
                
                <div class="form-group">
                    <label for="username">Tên đăng nhập * (tối thiểu 4 ký tự)</label>
                    <input type="text" id="username" name="username" required minlength="4" autofocus>
                </div>
                
                <div class="form-group">
                    <label for="password">Mật khẩu * (tối thiểu 6 ký tự)</label>
                    <input type="password" id="password" name="password" required minlength="6">
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword">Xác nhận mật khẩu *</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6">
                </div>
                
                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="fullName">Họ và tên *</label>
                    <input type="text" id="fullName" name="fullName" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Số điện thoại</label>
                    <input type="tel" id="phone" name="phone" placeholder="0123456789">
                </div>
                
                <div class="form-group">
                    <label for="address">Địa chỉ</label>
                    <textarea id="address" name="address" rows="3" placeholder="Nhập địa chỉ giao hàng..."></textarea>
                </div>
                
                <button type="submit" class="btn-submit">Đăng ký</button>
            </form>
            
            <p class="auth-link">Đã có tài khoản? <a href="login.jsp">Đăng nhập</a></p>
        </div>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>

