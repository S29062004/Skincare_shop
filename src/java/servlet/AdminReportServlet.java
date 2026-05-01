/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import jakarta.servlet.ServletException;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.OrderDAO;

@WebServlet("/admin-report")
public class AdminReportServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;trustServerCertificate=true;";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        resp.setContentType("text/html; charset=UTF-8");

        List<Double> dailyRevenue = new ArrayList<>();
        List<Double> monthlyRevenue = new ArrayList<>();
        List<Double> yearlyRevenue = new ArrayList<>();
        int orderCount = 0;
        int newCustomerCount = 0;
        List<Map<String, Object>> bestProducts = new ArrayList<>();

        try (Connection conn = DriverManager.getConnection(DB_URL)) {
            Statement st = conn.createStatement();

            // 1. Tổng số đơn hàng
            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM orders");
            if(rs.next()) orderCount = rs.getInt(1);

            // 2. Doanh thu 7 ngày gần nhất
            rs = st.executeQuery(
                "SELECT FORMAT(created_at,'yyyy-MM-dd') AS day, SUM(total_amount) AS total " +
                "FROM orders WHERE created_at >= DATEADD(day,-7,GETDATE()) " +
                "GROUP BY FORMAT(created_at,'yyyy-MM-dd') ORDER BY day"
            );
            while(rs.next()) dailyRevenue.add(rs.getDouble("total"));

            // 3. Doanh thu 6 tháng gần nhất
            rs = st.executeQuery(
                "SELECT YEAR(created_at) AS y, MONTH(created_at) AS m, SUM(total_amount) AS total " +
                "FROM orders WHERE created_at >= DATEADD(month,-6,GETDATE()) " +
                "GROUP BY YEAR(created_at), MONTH(created_at) ORDER BY y, m"
            );
            while(rs.next()) monthlyRevenue.add(rs.getDouble("total"));

            // 4. Doanh thu 3 năm gần nhất
            rs = st.executeQuery(
                "SELECT YEAR(created_at) AS y, SUM(total_amount) AS total FROM orders " +
                "GROUP BY YEAR(created_at) ORDER BY y DESC"
            );
            while(rs.next()) yearlyRevenue.add(rs.getDouble("total"));

            // 5. Số khách hàng mới tháng này
            rs = st.executeQuery("SELECT COUNT(*) FROM users WHERE MONTH(created_at) = MONTH(GETDATE()) AND YEAR(created_at) = YEAR(GETDATE())");
            if(rs.next()) newCustomerCount = rs.getInt(1);

            // 6. Top sản phẩm bán chạy nhất
            rs = st.executeQuery(
                "SELECT TOP 5 p.product_id, p.product_name, SUM(od.quantity) AS qty " +
                "FROM order_details od " +
                "JOIN orders o ON od.order_id = o.order_id " +
                "JOIN products p ON od.product_id = p.product_id " +
                "GROUP BY p.product_id, p.product_name " +
                "ORDER BY qty DESC"
            );
            while(rs.next()) {
                Map<String, Object> prod = new HashMap<>();
                prod.put("product_id", rs.getInt("product_id"));
                prod.put("product_name", rs.getString("product_name"));
                prod.put("qty", rs.getInt("qty"));
                bestProducts.add(prod);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        // --- MỚI: Lấy Top Khách Hàng từ DAO ---
        OrderDAO orderDAO = new OrderDAO();
        List<Map<String, Object>> topCustomers = orderDAO.getTopCustomers(5);
        req.setAttribute("topCustomers", topCustomers);
        // --------------------------------------

        req.setAttribute("dailyRevenue", dailyRevenue);
        req.setAttribute("monthlyRevenue", monthlyRevenue);
        req.setAttribute("yearlyRevenue", yearlyRevenue);
        req.setAttribute("orderCount", orderCount);
        req.setAttribute("newCustomerCount", newCustomerCount);
        req.setAttribute("bestProducts", bestProducts);

        req.getRequestDispatcher("admin-report.jsp").forward(req, resp);
    }
}


