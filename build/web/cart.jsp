<%-- 
    Document   : cart
    Created on : Oct 24, 2025, 11:52:33 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.CartItem, java.util.Map" %>
<%
    // LẤY cart từ session (lấy từ header.jsp rồi, không định nghĩa lại)
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    
    double totalAmount = 0;
    if (cart != null) {
        for (CartItem item : cart.values()) {
            totalAmount += item.getTotalPrice();
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - Skincare Shop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <h1 class="page-title">Giỏ hàng của bạn</h1>
        
        <% if (cart != null && !cart.isEmpty()) { %>
            <div class="cart-container">
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Hình ảnh</th>
                            <th>Sản phẩm</th>
                            <th>Đơn giá</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (CartItem item : cart.values()) { %>
                            <tr>
                                <td>
                                    <img src="images/<%= item.getProduct().getImageUrl() %>" 
                                         alt="<%= item.getProduct().getProductName() %>" 
                                         class="cart-product-image">
                                </td>
                                <td><%= item.getProduct().getProductName() %></td>
                                <td><%= String.format("%,.0f", item.getProduct().getDisplayPrice()) %>đ</td>
                                <td>
                                    <form action="cart" method="post" class="quantity-form">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getProductId() %>">
                                        <input type="number" name="quantity" value="<%= item.getQuantity() %>" 
                                               min="1" max="<%= item.getProduct().getStockQuantity() %>">
                                        <button type="submit" class="btn-update">Cập nhật</button>
                                    </form>
                                </td>
                                <td><%= String.format("%,.0f", item.getTotalPrice()) %>đ</td>
                                <td>
                                    <form action="cart" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getProductId() %>">
                                        <button type="submit" class="btn-remove">Xóa</button>
                                    </form>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
                
                <div class="cart-summary">
                    <div class="cart-actions">
                        <a href="products" class="btn-continue">Tiếp tục mua sắm</a>
                        <form action="cart" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="clear">
                            <button type="submit" class="btn-clear" onclick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?')">Xóa giỏ hàng</button>
                        </form>
                    </div>
                    
                    <div class="cart-total">
                        <h3>Tổng cộng: <span><%= String.format("%,.0f", totalAmount) %>đ</span></h3>
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="checkout">
                            <button type="submit" class="btn-checkout">Tiến hành đặt hàng</button>
                        </form>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="empty-cart">
                <p>Giỏ hàng của bạn đang trống!</p>
                <a href="products" class="btn-primary">Mua sắm ngay</a>
            </div>
        <% } %>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    <script src="js/main.js"></script>
</body>
</html>


