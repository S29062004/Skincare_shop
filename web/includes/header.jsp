<%-- 
    Document   : header
    Created on : Oct 25, 2025, 12:43:30 AM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.CartItem, java.util.Map" %>

<%
    User currentUser = (User) session.getAttribute("user");
    Object cartObj = session.getAttribute("cart");
    
    // Logic đếm giỏ hàng
    int cartItemCount = 0;
    if (cartObj != null) {
        try {
            @SuppressWarnings("unchecked")
            Map<Integer, CartItem> tempCart = (Map<Integer, CartItem>) cartObj;
            cartItemCount = tempCart.size();
        } catch (Exception e) {
            cartItemCount = 0;
        }
    }

    // Logic kiểm tra quyền Admin
    boolean isAdmin = false;
    if (currentUser != null && "admin".equals(currentUser.getRole())) {
        isAdmin = true;
    }
%>

<header>
    <div class="top-menu">
        <div class="container">
            <div class="user-info">
                <% if (currentUser != null) { %>
                    <span>Xin chào, <%= currentUser.getFullName() %></span>
                    <form action="user" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="logout">
                        <button type="submit" class="link-button">Đăng xuất</button>
                    </form>
                <% } else { %>
                    <a href="login.jsp">Đăng nhập</a>
                    <a href="register.jsp">Đăng ký</a>
                <% } %>
            </div>
        </div>
    </div>
    
    <nav class="main-nav">
        <div class="container">
            <div class="logo">
                <a href="index.jsp">
                    <h1>Skincare Shop</h1>
                </a>
            </div>
            
            <ul class="menu">
                <li><a href="index.jsp">Trang chủ</a></li>
                <li><a href="products">Sản phẩm</a></li>
                
                <%-- Menu Danh mục (Cũ) --%>
                <li class="dropdown">
                    <a href="#">Danh mục</a>
                    <ul class="dropdown-menu">
                        <li><a href="products?action=category&id=1">Sữa rửa mặt</a></li>
                        <li><a href="products?action=category&id=2">Kem dưỡng da</a></li>
                        <li><a href="products?action=category&id=3">Serum</a></li>
                        <li><a href="products?action=category&id=4">Mặt nạ</a></li>
                        <li><a href="products?action=category&id=5">Kem chống nắng</a></li>
                        <li><a href="products?action=category&id=6">Tẩy trang</a></li>
                    </ul>
                </li>
                
                <%-- Menu Chat (Mới thêm) --%>
                <li><a href="chat.jsp">Chat hỗ trợ</a></li>

                <%-- Menu Admin (Mới thêm - Chỉ hiện khi là Admin) --%>
                <% if (isAdmin) { %>
                <li class="dropdown">
                    <a href="#" style="color: #f6728d; font-weight: bold;">Quản trị ▼</a>
                    <ul class="dropdown-menu">
                        <li><a href="admin-products">Quản lý Sản phẩm</a></li>
                        <li><a href="admin-orders.jsp">Quản lý Đơn hàng</a></li>
                        <li><a href="admin-report">Báo cáo Thống kê</a></li>
                        <li><a href="admin-upload.jsp">Upload Ảnh</a></li>
                    </ul>
                </li>
                <% } %>

                <li><a href="contact.jsp">Liên hệ</a></li>
            </ul>
            
            <div class="nav-actions">
                <form action="products" method="get" class="search-form">
                    <input type="hidden" name="action" value="search">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm...">
                    <button type="submit">🔍</button>
                </form>
                
                <a href="cart.jsp" class="cart-icon">
                    🛒
                    <% if (cartItemCount > 0) { %>
                        <span class="cart-count"><%= cartItemCount %></span>
                    <% } %>
                </a>
            </div>
        </div>
    </nav>
</header>