<%-- 
    Document   : product-detail
    Created on : Oct 24, 2025, 11:52:01 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Product" %>
<%
    Product product = (Product) request.getAttribute("product");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= product.getProductName() %> - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <div class="product-detail">
            <div class="product-detail-image">
                <img src="images/<%= product.getImageUrl() %>" alt="<%= product.getProductName() %>">
                <% if (product.isNew()) { %>
                    <span class="badge badge-new">Mới</span>
                <% } %>
                <% if (product.hasDiscount()) { %>
                    <span class="badge badge-sale">-<%= product.getDiscountPercentage() %>%</span>
    ff            <% } %>
            </div>
            
            <div class="product-detail-info">
                <h1><%= product.getProductName() %></h1>
                <p class="product-category">Danh mục: <%= product.getCategoryName() %></p>
                
                <div class="product-price-detail">
                    <% if (product.hasDiscount()) { %>
                        <span class="price-old"><%= String.format("%,.0f", product.getPrice()) %>đ</span>
                        <span class="price-new"><%= String.format("%,.0f", product.getDiscountPrice()) %>đ</span>
                        <span class="discount-percent">Tiết kiệm <%= product.getDiscountPercentage() %>%</span>
                    <% } else { %>
                        <span class="price-current"><%= String.format("%,.0f", product.getPrice()) %>đ</span>
                    <% } %>
                </div>
                
                <div class="product-description">
                    <h3>Mô tả sản phẩm</h3>
                    <p><%= product.getDescription() %></p>
                </div>
                
                <div class="product-stock">
                    <% if (product.getStockQuantity() > 0) { %>
                        <p class="in-stock">✓ Còn hàng (Còn <%= product.getStockQuantity() %> sản phẩm)</p>
                    <% } else { %>
                        <p class="out-of-stock">✗ Hết hàng</p>
                    <% } %>
                </div>
                
                <% if (product.getStockQuantity() > 0) { %>
                    <form action="cart" method="post" class="add-to-cart-form">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                        
                        <div class="quantity-selector">
                            <label>Số lượng:</label>
                            <input type="number" name="quantity" value="1" min="1" max="<%= product.getStockQuantity() %>">
                        </div>
                        
                        <button type="submit" class="btn-add-cart">Thêm vào giỏ hàng</button>
                    </form>
                <% } %>
            </div>
        </div>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>

