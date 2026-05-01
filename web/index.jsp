<%-- 
    Document   : index
    Created on : Oct 24, 2025, 11:42:35 PM
    Author     : cps
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="util.ProductDAO, model.Product, java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    List<Product> newProducts = productDAO.getNewProducts(8);
    List<Product> saleProducts = productDAO.getSaleProducts(8);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
   
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Skincare Shop - Mỹ phẩm chăm sóc da</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <!-- Banner -->
    <section class="banner">
        <div class="banner-content">
            <h1>Chăm sóc làn da của bạn</h1>
            <p>Sản phẩm mỹ phẩm chất lượng cao từ các thương hiệu uy tín</p>
            <a href="products" class="btn-primary">Mua sắm ngay</a>
        </div>
    </section>
    
    <!-- Sản phẩm mới -->
    <section class="products-section">
        <div class="container">
            <h2 class="section-title">Sản phẩm mới</h2>
            <div class="products-grid">
                <% for (Product product : newProducts) { %>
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
                <% } %>
            </div>
        </div>
    </section>
    
    <!-- Sản phẩm giảm giá -->
    <section class="products-section sale-section">
        <div class="container">
            <h2 class="section-title">Sản phẩm giảm giá</h2>
            <div class="products-grid">
                <% for (Product product : saleProducts) { %>
                    <div class="product-card">
                        <div class="product-image">
                            <img src="images/<%= product.getImageUrl() %>" alt="<%= product.getProductName() %>">
                            <% if (product.hasDiscount()) { %>
                                <span class="badge badge-sale">-<%= product.getDiscountPercentage() %>%</span>
                            <% } %>
                        </div>
                        <div class="product-info">
                            <h3><%= product.getProductName() %></h3>
                            <div class="product-price">
                                <span class="price-old"><%= String.format("%,.0f", product.getPrice()) %>đ</span>
                                <span class="price-new"><%= String.format("%,.0f", product.getDiscountPrice()) %>đ</span>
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
                <% } %>
            </div>
        </div>
    </section>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>
