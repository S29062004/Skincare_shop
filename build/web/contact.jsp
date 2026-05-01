<%-- 
    Document   : contact
    Created on : Oct 24, 2025, 11:54:11 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liên hệ - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <h1 class="page-title">Liên hệ với chúng tôi</h1>
        
        <% String successMessage = (String) request.getAttribute("successMessage"); %>
        <% if (successMessage != null) { %>
            <div class="alert alert-success"><%= successMessage %></div>
        <% } %>
        
        <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
        <% if (errorMessage != null) { %>
            <div class="alert alert-error"><%= errorMessage %></div>
        <% } %>
        
        <div class="contact-container">
            <div class="contact-info">
                <h2>Thông tin liên hệ</h2>
                <div class="info-item">
                    <h3>📍 Địa chỉ</h3>
                    <p>218 , Tam Trinh , HÀ NỘi</p>
                </div>
                
                <div class="info-item">
                    <h3>📞 Hotline</h3>
                    <p>1900-xxxx</p>
                </div>
                
                <div class="info-item">
                    <h3>📧 Email</h3>
                    <p>info@skincareshop.vn</p>
                </div>
                
                <div class="info-item">
                    <h3>⏰ Giờ làm việc</h3>
                    <p>Thứ 2 - Thứ 7: 8:00 - 22:00</p>
                    <p>Chủ nhật: 9:00 - 21:00</p>
                </div>
            </div>
            
            <div class="contact-form-wrapper">
                <h2>Gửi tin nhắn cho chúng tôi</h2>
                <form action="contact" method="post" class="contact-form">
                    <div class="form-group">
                        <label>Họ và tên *</label>
                        <input type="text" name="name" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Email *</label>
                        <input type="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Tiêu đề</label>
                        <input type="text" name="subject">
                    </div>
                    
                    <div class="form-group">
                        <label>Nội dung *</label>
                        <textarea name="message" rows="5" required></textarea>
                    </div>
                    
                    <button type="submit" class="btn-submit">Gửi tin nhắn</button>
                </form>
            </div>
        </div>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>

