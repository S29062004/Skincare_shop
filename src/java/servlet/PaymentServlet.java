/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.util.regex.Pattern;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String payMethod = request.getParameter("payment_method");

        // Nếu chưa chọn phương thức, quay lại payment.jsp và báo lỗi
        if (payMethod == null || payMethod.isEmpty()) {
            response.sendRedirect("payment.jsp?error=1");
            return;
        }

        String message = "";
        boolean success = false;
        if ("qr".equals(payMethod)) {
            message = "Bạn đã thanh toán thành công.<br>Đơn hàng sẽ được kiểm tra và giao đến bạn sau khi xác thực!";
            success = true;
        } else if ("card".equals(payMethod)) {
            String cardNumber = request.getParameter("card_number");
            String exp = request.getParameter("exp");
            String cvv = request.getParameter("cvv");
            String cardName = request.getParameter("card_name");
            boolean valid = cardNumber != null && cardNumber.matches("\\d{16}")
                         && exp != null && exp.matches("\\d{2}/\\d{2}")
                         && cvv != null && cvv.matches("\\d{3}")
                         && cardName != null && cardName.length() >= 4;
            if(valid){
                message = "Thanh toán thẻ thành công! Đơn hàng sẽ được xác nhận và tiến hành giao hàng ngay.";
                success = true;
            } else {
                message = "Thông tin thẻ không hợp lệ. Vui lòng kiểm tra lại!";
                success = false;
            }
        } else if ("cod".equals(payMethod)) {
            message = "Bạn đã chọn thanh toán khi nhận hàng.<br>Đơn hàng đã được xác nhận và tiến hành giao hàng ngay!";
            success = true;
        } else {
            message = "Vui lòng chọn phương thức thanh toán.";
            success = false;
        }

        request.setAttribute("message", message);
        request.setAttribute("success", success);
        request.getRequestDispatcher("payment-success.jsp").forward(request, response);
    }
}


