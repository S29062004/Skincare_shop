<%-- 
    Document   : order-success
    Created on : Oct 25, 2025, 10:13:08 AM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Hàng Thành Công - Skincare Shop</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e89ba7 0%, #f5c9ce 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .success-card {
            background: white;
            padding: 60px 40px;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 500px;
            animation: slideUp 0.5s ease;
        }
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .success-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #4caf50 0%, #45a049 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            animation: scaleIn 0.5s ease 0.2s both;
        }
        @keyframes scaleIn {
            from {
                transform: scale(0);
            }
            to {
                transform: scale(1);
            }
        }
        .success-icon::before {
            content: "✓";
            font-size: 60px;
            color: white;
            font-weight: bold;
        }
        h1 {
            color: #333;
            margin-bottom: 15px;
            font-size: 28px;
        }
        .order-number {
            color: #e89ba7;
            font-size: 20px;
            font-weight: bold;
            margin: 20px 0;
        }
        p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 30px;
        }
        .btn {
            display: inline-block;
            padding: 15px 40px;
            background: linear-gradient(135deg, #e89ba7 0%, #c77a85 100%);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
            transition: all 0.3s ease;
            margin: 10px;
        }
        .btn:hover {
            background: linear-gradient(135deg, #c77a85 0%, #a6616e 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(232, 155, 167, 0.4);
        }
        .btn-secondary {
            background: transparent;
            border: 2px solid #e89ba7;
            color: #e89ba7;
        }
        .btn-secondary:hover {
            background: #e89ba7;
            color: white;
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="success-icon"></div>
        <h1>Đặt Hàng Thành Công!</h1>
        <% 
            Integer orderId = (Integer) request.getAttribute("orderId");
            if (orderId != null) {
        %>
            <div class="order-number">Đơn hàng #<%= orderId %></div>
        <% } %>
        <p>
            Cảm ơn bạn đã đặt hàng! Đơn hàng của bạn đang được xử lý.<br>
            Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất.
        </p>
        <a href="order.jsp" class="btn">Xem Đơn Hàng</a>
        <a href="index.jsp" class="btn btn-secondary">Về Trang Chủ</a>
    </div>
</body>
</html>

