<%-- 
    Document   : login
    Created on : Oct 24, 2025, 11:51:19 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <div class="auth-container">
            <h1>Đăng nhập</h1>
            
            <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
            <% if (errorMessage != null) { %>
                <div class="alert alert-error"><%= errorMessage %></div>
            <% } %>
            
            <% String successMessage = (String) request.getAttribute("successMessage"); %>
            <% if (successMessage != null) { %>
                <div class="alert alert-success"><%= successMessage %></div>
            <% } %>
            
            <form action="user" method="post" class="auth-form">
                <input type="hidden" name="action" value="login">
                
                <div class="form-group">
                    <label>Tên đăng nhập *</label>
                    <input type="text" name="username" required>
                </div>
                
                <div class="form-group">
                    <label>Mật khẩu *</label>
                    <input type="password" name="password" required>
                </div>
                
                <button type="submit" class="btn-submit">Đăng nhập</button>
            </form>
            
            <p class="auth-link">Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a></p>
        </div>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>

