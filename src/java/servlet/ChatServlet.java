/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/chat")
public class ChatServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;trustServerCertificate=true;";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String senderStr = request.getParameter("sender");
        String receiverStr = request.getParameter("receiver");
        String msg = request.getParameter("msg_text");

        if(senderStr == null || receiverStr == null || msg == null || msg.trim().isEmpty()) {
            response.getWriter().write("{\"status\":\"fail\",\"reason\":\"input-null\"}");
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL);
             PreparedStatement ps = conn.prepareStatement(
                 "INSERT INTO messages (sender_id, receiver_id, msg_text) VALUES (?, ?, ?)")) {
            ps.setInt(1, Integer.parseInt(senderStr));
            ps.setInt(2, Integer.parseInt(receiverStr));
            ps.setString(3, msg);
            ps.executeUpdate();
        } catch (Exception e) {
            response.getWriter().write("{\"status\":\"fail\",\"reason\":\"sql-error\"}");
            e.printStackTrace();
            return;
        }
        response.getWriter().write("{\"status\":\"ok\"}");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        String uid1 = request.getParameter("uid1");
        String uid2 = request.getParameter("uid2");

        if(uid1 == null || uid2 == null) {
            response.getWriter().write("[]");
            return;
        }

        StringBuilder sb = new StringBuilder("[");
        try (Connection conn = DriverManager.getConnection(DB_URL);
             PreparedStatement ps = conn.prepareStatement(
                 "SELECT * FROM messages WHERE (sender_id=? AND receiver_id=?) OR (sender_id=? AND receiver_id=?) ORDER BY sent_at")) {
            ps.setInt(1, Integer.parseInt(uid1));
            ps.setInt(2, Integer.parseInt(uid2));
            ps.setInt(3, Integer.parseInt(uid2));
            ps.setInt(4, Integer.parseInt(uid1));
            ResultSet rs = ps.executeQuery();

            boolean first = true;
            while (rs.next()) {
                if (!first) sb.append(",");
                String message = rs.getString("msg_text");
                if(message == null) message = "";
                sb.append("{\"sender\":").append(rs.getInt("sender_id"))
                  .append(",\"msg\":\"").append(message.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r","").replace("\n", "\\n"))
                  .append("\",\"date\":\"").append(rs.getTimestamp("sent_at")).append("\"}");
                first = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        sb.append("]");
        response.getWriter().write(sb.toString());
    }
}


