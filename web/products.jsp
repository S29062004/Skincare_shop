e21w<%-- 
    Document   : products
    Created on : Oct 24, 2025, 11:50:38 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Product, java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<Product> products = (List<Product>) request.getAttribute("products");
    String keyword = (String) request.getAttribute("keyword");
    
    // Lấy thông tin phân trang từ Servlet gửi sang
    int currentPage = (request.getAttribute("currentPage") != null) ? (Integer)request.getAttribute("currentPage") : 1;
    int totalPages = (request.getAttribute("totalPages") != null) ? (Integer)request.getAttribute("totalPages") : 1;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản phẩm - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        /* CSS CHO LƯỚI SẢN PHẨM (3 CỘT) */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr); /* Chia đều 3 cột */
            gap: 30px; /* Khoảng cách giữa các ô */
            margin-bottom: 40px;
        }

        /* Responsive: Màn hình nhỏ thì về 2 cột hoặc 1 cột */
        @media (max-width: 992px) {
            .products-grid { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 576px) {
            .products-grid { grid-template-columns: 1fr; }
        }

        /* CSS CHO PHÂN TRANG */
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 40px;
            margin-bottom: 60px;
        }
        .pagination a {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 40px;
            height: 40px;
            border: 1px solid #ffe4ec;
            border-radius: 8px;
            color: #f6728d;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .pagination a:hover {
            background-color: #fff0f5;
            border-color: #f6728d;
        }
        .pagination a.active {
            background-color: #f6728d;
            color: white;
            border-color: #f6728d;
        }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <div class="page-header">
            <h1>Sản phẩm</h1>
            <% if (keyword != null && !keyword.isEmpty()) { %>
                <p>Kết quả tìm kiếm cho: "<%= keyword %>"</p>
            <% } %>
        </div>
        
        <div class="products-grid">
            <% if (products != null && !products.isEmpty()) {
                for (Product product : products) { %>
                    <div class="product-card">
                        <div class="product-image">
                            <img src="images/<%= product.getImageUrl() %>" alt="<%= product.getProductName() %>">
                            <% if (product.isNew()) { %>
                                <span class="badge badge-new">Mới</span>
                            <% } %>
                            <% if (product.hasDiscount()) { %>
                                <span class="badge badge-sale">-<%= product.getDiscountPercentage() %>%</span>
                            <% } %>
                        </div>
                        <div class="product-info">
                            <span class="product-category"><%= product.getCategoryName() %></span>
                            <h3><%= product.getProductName() %></h3>
                            <div class="product-price">
                                <% if (product.hasDiscount()) { %>
                                    <span class="price-old"><%= String.format("%,.0f", product.getPrice()) %>đ</span>
                                    <span class="price-new"><%= String.format("%,.0f", product.getDiscountPrice()) %>đ</span>
                                <% } else { %>
                                    <span class="price-current"><%= String.format("%,.0f", product.getPrice()) %>đ</span>
                                <% } %>
                            </div>
                            <div class="product-actions">
                                <a href="products?action=detail&id=<%= product.getProductId() %>" class="btn-view">Xem chi tiết</a>
                                <form action="cart" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                                    <input type="hidden" name="quantity" value="1">
                                    <button type="submit" class="btn-cart">Thêm vào giỏ</button>
                                </form>
                            </div>
                        </div>
                    </div>
                <% }
            } else { %>
                <p class="no-products" style="grid-column: 1/-1; text-align: center;">Không tìm thấy sản phẩm nào.</p>
            <% } %>
        </div>

        <%-- HIỂN THỊ THANH PHÂN TRANG (Chỉ hiện khi có nhiều hơn 1 trang và không phải đang tìm kiếm) --%>
        <% if (totalPages > 1 && keyword == null) { %>
        <div class="pagination">
            <%-- Nút Previous --%>
            <% if (currentPage > 1) { %>
                <a href="products?page=<%= currentPage - 1 %>" style="width: auto; padding: 0 15px;">« Trước</a>
            <% } %>

            <%-- Các số trang --%>
            <% for (int i = 1; i <= totalPages; i++) { %>
                <a href="products?page=<%= i %>" class="<%= (i == currentPage) ? "active" : "" %>">
                    <%= i %>
                </a>
            <% } %>

            <%-- Nút Next --%>
            <% if (currentPage < totalPages) { %>
                <a href="products?page=<%= currentPage + 1 %>" style="width: auto; padding: 0 15px;">Sau »</a>
            <% } %>
        </div>
        <% } %>

    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>

