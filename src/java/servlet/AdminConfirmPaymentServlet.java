/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;


/**
 *
 * @author cps
 */
@WebServlet("/admin-confirm-payment")
public class AdminConfirmPaymentServlet extends HttpServlet {
    
    private static final String DB_URL = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;"
                                         + "databaseName=skincare_shop1;"
                                         + "integratedSecurity=true;"
                                         + "encrypt=false;"
                                         + "trustServerCertificate=true;";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");

        // Kiểm tra quyền admin
        if (!"admin".equals(role)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr == null || orderIdStr.isEmpty()) {
            response.sendRedirect("admin-orders.jsp?error=1");
            return;
        }

        int orderId;
        try {
            orderId = Integer.parseInt(orderIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("admin-orders.jsp?error=2");
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL);
             PreparedStatement ps = conn.prepareStatement("UPDATE orders SET status = N'Đã thanh toán' WHERE order_id = ?")) {

            ps.setInt(1, orderId);
            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated > 0) {
                response.sendRedirect("admin-orders.jsp?success=1");
            } else {
                response.sendRedirect("admin-orders.jsp?error=3");
            }

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("admin-orders.jsp?error=4");
        }
    }
}
