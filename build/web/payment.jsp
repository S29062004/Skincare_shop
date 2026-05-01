<%-- 
    Document   : payment
    Created on : Oct 28, 2025
    Updated on : Nov 26, 2025 (Fix Logic)
    Author     : cps
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%
    // 1. XỬ LÝ TỔNG TIỀN (Lấy từ cả Attribute hoặc Parameter)
    double totalAmount = 0.0;
    
    // Ưu tiên lấy từ Servlet (Attribute)
    if (request.getAttribute("totalAmount") != null) {
        totalAmount = (Double) request.getAttribute("totalAmount");
    } 
    // Nếu không có, lấy từ Form (Parameter - trường hợp thanh toán lại)
    else if (request.getParameter("totalAmount") != null && !request.getParameter("totalAmount").isEmpty()) {
        try {
            totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        } catch (NumberFormatException e) {
            totalAmount = 0.0;
        }
    }

    // 2. XỬ LÝ ORDER ID
    Object orderIdObj = request.getAttribute("orderId");
    String orderId = "";
    
    if (orderIdObj != null) {
        orderId = orderIdObj.toString();
    } else {
        orderId = request.getParameter("orderId");
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán đơn hàng</title>
    <link href="https://fonts.googleapis.com/css?family=Quicksand:400,600&display=swap" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            background: linear-gradient(115deg, #ffe3ec 0%, #f9e4ec 100%);
            font-family: 'Quicksand', Arial, sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        .payment-container {
            background: #fff;
            margin: 42px auto;
            max-width: 420px;
            border-radius: 16px;
            box-shadow: 0 8px 32px 0 rgba(246,114,141,0.12);
            padding: 34px 22px 36px 22px;
        }
        h1 {
            text-align: center;
            color: #ee4177;
            margin-bottom: 24px;
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: 1px;
        }
        .amount-box {
            background: linear-gradient(90deg,#fda085 30%,#f6728d 100%);
            color: #fff;
            font-size: 1.35rem;
            font-weight: 600;
            text-align: center;
            padding: 17px 0 15px 0;
            border-radius: 10px;
            margin-bottom: 28px;
            margin-top: 2px;
            box-shadow: 0 2px 8px 0 #ffaabb44;
            letter-spacing: 0.7px;
        }
        .tab-payment {
            display: flex;
            gap: 8px;
            margin-bottom: 22px;
            justify-content: center;
        }
        .tab-payment label {
            cursor: pointer;
            font-weight: 600;
            padding: 10px 18px;
            border-radius: 7px;
            border: 2px solid #ffe4ec;
            background: #fafcfa;
            box-shadow: 0 2px 7px #ffe4ec44;
            font-size: 1.03rem;
            display: flex;
            align-items: center;
            transition: background .2s, color .2s;
        }
        .tab-payment input[type=radio] { display: none; }
        .tab-payment input[type=radio]:checked+span {
            background: #ee4177;
            color: #fff;
            padding: 10px 18px;
            border-radius: 7px;
        }
        .tab-payment span {
            padding: 8px 13px;
            border-radius: 6px;
        }
        .payment-section {
            background: #fff6fa;
            padding: 20px 8px 18px 8px;
            border-radius: 11px;
            margin-bottom: 12px;
            text-align: center;
            min-height: 108px;
            box-shadow: 0 1px 4px #e67bab10;
        }
        .qr-img {
            width: 120px;
            border-radius: 8px;
            margin: 15px 7px 8px 7px;
            box-shadow: 0 2px 6px #ffe4ec44;
            border: 1px solid #f6728d24;
            vertical-align: middle;
        }
        .card-form input {
            display: block;
            padding: 9px 10px;
            margin: 10px auto 14px auto;
            width: 86%;
            border-radius: 7px;
            border: 1.2px solid #ee417755;
            background: #fff7f6;
            font-size: 15px;
        }
        .card-form input:focus { border-color: #ee4177; outline: none; }
        .pay-btn {
            display: block;
            margin: 23px auto 0 auto;
            background: linear-gradient(90deg,#fda085 35%,#ee4177 100%);
            color: #fff;
            font-weight: 700;
            border: none;
            border-radius: 8px;
            padding: 13px 45px;
            font-size: 18px;
            letter-spacing: 1px;
            box-shadow: 0 4px 14px #ee417726;
            cursor: pointer;
            transition: background .2s, box-shadow .2s, transform .1s;
        }
        .pay-btn:hover {
            background: linear-gradient(80deg,#ee4177 0,#fda085 70%);
            box-shadow: 0 8px 23px #f6728d38;
            transform: translateY(-1.5px) scale(1.019);
        }
        .method-desc {
            margin-bottom: 10px;
            font-size: 1.07rem;
            color: #e82f71;
            font-weight: 500;
        }
        @media (max-width: 500px) {
            .payment-container { padding: 14px 1vw 16px; width: 98vw; min-width: unset;}
            h1 { font-size: 1.18rem;}
            .amount-box { font-size:1.12rem; }
        }
    </style>
</head>
<body>
    <div class="payment-container">
        <h1>Thanh toán đơn hàng</h1>
        <div class="amount-box">
            Số tiền cần thanh toán: <span style="font-size:1.46rem; white-space:nowrap;">
                <%= String.format("%,.0f", totalAmount) %> ₫
            </span>
        </div>
        
        <%-- Đã sửa action thành 'order' --%>
        <form action="order" method="post">
            
            <%-- QUAN TRỌNG: Gửi action và orderId về Servlet --%>
            <input type="hidden" name="action" value="confirm_payment">
            <input type="hidden" name="orderId" value="<%= orderId %>">
            
            <div class="tab-payment">
                <label>
                    <input type="radio" name="payment_method" value="qr" checked>
                    <span>QR ngân hàng/MoMo</span>
                </label>
                <label>
                    <input type="radio" name="payment_method" value="card">
                    <span>Thẻ Visa/Master</span>
                </label>
                <label>
                    <input type="radio" name="payment_method" value="cod">
                    <span>Thanh toán khi nhận hàng</span>
                </label>
            </div>
            <div id="payment-content" class="payment-section"></div>
            <button type="submit" class="pay-btn">Xác nhận thanh toán</button>
        </form>
    </div>
    <script>
        const content = document.getElementById('payment-content');
        function render(method) {
            if(method === "qr") {
                content.innerHTML = `<div class='method-desc'>Quét mã QR bằng App ngân hàng hoặc MoMo để thanh toán nhanh.</div>
                    <img src="images/qr-bank.jpg" alt="QR Ngân hàng" class="qr-img">
                    <img src="images/qr-momo.jpg" alt="QR MoMo" class="qr-img">
                    <div style="font-size:14px;color:#777;margin-top:15px;">Sau khi thanh toán, nhấn <b>'Xác nhận thanh toán'</b></div>`;
            } else if(method === "card") {
                content.innerHTML = `<div class='method-desc'>Nhập thông tin thẻ: (Visa, Master, JCB...)</div>
                <div class="card-form">
                    <input type="text" maxlength="19" placeholder="Số thẻ (16 số)" name="card_number">
                    <input type="text" placeholder="Chủ thẻ (Tên in trên thẻ)" name="card_name">
                    <input type="text" maxlength="5" placeholder="MM/YY" name="exp">
                    <input type="text" maxlength="3" placeholder="CVV" name="cvv">
                </div>
                <div style="font-size:14px; color:#7d155b; font-weight:500;">
                    Hệ thống sẽ kiểm tra thẻ khi bạn nhấn <b>'Xác nhận thanh toán'</b>.
                </div>`;
            } else {
                content.innerHTML = `<div class='method-desc'>Bạn sẽ thanh toán tiền mặt khi nhận hàng (COD).</div>
                                     <div style="color:#455a64; font-size:14px;">Xin cảm ơn quý khách đã tin tưởng đặt hàng!</div>`;
            }
        }
        document.querySelectorAll('input[name="payment_method"]').forEach(el=>{
            el.addEventListener('change',()=>render(el.value));
        });
        render("qr");
    </script>
</body>
</html>