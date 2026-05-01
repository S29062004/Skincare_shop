/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;


import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Map;
import model.CartItem;
import model.User;
import util.OrderDAO;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO;
    
    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action"); // Lấy action từ form
        
        // TRƯỜNG HỢP 1: XÁC NHẬN THANH TOÁN (Từ trang payment.jsp gửi về)
        if ("confirm_payment".equals(action)) {
            try {
                int orderId = Integer.parseInt(request.getParameter("orderId"));
                
                // Cập nhật trạng thái thành "Đã thanh toán"
                // Lưu ý: Đảm bảo chuỗi này khớp với độ dài cột trong SQL (NVARCHAR 50)
                boolean updated = orderDAO.updateOrderStatus(orderId, "Đã thanh toán");
                
                if (updated) {
                    // Chuyển hướng về trang chủ hoặc trang thông báo thành công
                    // Bạn có thể tạo file 'payment-success.jsp' nếu muốn đẹp hơn
                    response.sendRedirect("payment-success.jsp");
                } else {
                    response.getWriter().write("Lỗi cập nhật trạng thái đơn hàng.");
                }
            } catch (NumberFormatException e) {
                response.getWriter().write("Lỗi ID đơn hàng không hợp lệ.");
            }
            return;
        }

        // TRƯỜNG HỢP 2: TẠO ĐƠN HÀNG (Mặc định hoặc action="checkout")
        // (Đây là code cũ của bạn, giữ nguyên logic tạo đơn)
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        @SuppressWarnings("unchecked")
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        String shippingAddress = request.getParameter("shippingAddress");
        String phone = request.getParameter("phone");
        
        double totalAmount = 0;
        for (CartItem item : cart.values()) {
            totalAmount += item.getTotalPrice();
        }
        
        // Tạo order với trạng thái mặc định "Pending"
        int orderId = orderDAO.createOrder(user.getUserId(), totalAmount, shippingAddress, phone);
        
        if (orderId > 0) {
            for (CartItem item : cart.values()) {
                orderDAO.addOrderDetail(orderId, 
                    item.getProduct().getProductId(),
                    item.getQuantity(),
                    item.getProduct().getDisplayPrice());
                
                orderDAO.updateProductStock(
                    item.getProduct().getProductId(),
                    item.getQuantity());
            }
            cart.clear(); // Xóa giỏ hàng

            // Chuyển sang trang thanh toán
            request.setAttribute("orderId", orderId);
            request.setAttribute("totalAmount", totalAmount); 
            request.getRequestDispatcher("payment.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Đặt hàng thất bại! Vui lòng thử lại.");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
}