<%-- 
    Document   : payment-success
    Created on : Oct 25, 2025, 10:07:53 AM
    Author     : cps
--%>

<%-- 
    Document   : payment-success
    Created on : Nov 26, 2025
    Author     : GemAI
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán thành công</title>
    <link href="https://fonts.googleapis.com/css?family=Quicksand:400,600,700&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #fff0f5 0%, #ffe6f0 100%);
            font-family: 'Quicksand', Arial, sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .success-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(246, 114, 141, 0.15);
            text-align: center;
            max-width: 400px;
            width: 90%;
            animation: popIn 0.5s ease;
        }
        .icon-circle {
            width: 80px;
            height: 80px;
            background: #d4edda;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        .checkmark {
            color: #28a745;
            font-size: 40px;
        }
        h1 {
            color: #f6728d;
            margin: 0 0 10px;
            font-weight: 700;
        }
        p {
            color: #666;
            margin-bottom: 30px;
            line-height: 1.5;
        }
        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .btn {
            padding: 12px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.2s;
        }
        .btn:hover {
            transform: translateY(-2px);
        }
        .btn-home {
            background: #f6728d;
            color: white;
        }
        .btn-order {
            background: #fff;
            color: #f6728d;
            border: 2px solid #f6728d;
        }
        @keyframes popIn {
            0% { opacity: 0; transform: scale(0.8); }
            100% { opacity: 1; transform: scale(1); }
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="icon-circle">
            <span class="checkmark">✔</span>
        </div>
        <h1>Thanh toán thành công!</h1>
        <p>Cảm ơn bạn đã mua sắm tại Skincare Shop. Đơn hàng của bạn đã được xác nhận và sẽ sớm được giao.</p>
        
        <div class="btn-group">
            <%-- Giả sử trang xem lịch sử đơn hàng của bạn tên là order.jsp --%>
            <a href="order.jsp" class="btn btn-home">Xem đơn hàng của tôi</a>
            <a href="index.jsp" class="btn btn-order">Tiếp tục mua sắm</a>
        </div>
    </div>
</body>
</html>

