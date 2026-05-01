<%-- 
    Document   : admin-orders
    Created on : Nov 3, 2025, 1:46:34 PM
    Author     : cps
--%>

<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String role = (String) session.getAttribute("role");
    if(!"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Map<String, Object>> orders = new ArrayList<>();
    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String url = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;trustServerCertificate=true;";
        try(Connection conn = DriverManager.getConnection(url);
            PreparedStatement ps = conn.prepareStatement("SELECT o.order_id, u.username, o.total_amount, o.status, o.delivery_status FROM orders o JOIN users u ON o.user_id = u.user_id")) {
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("order_id", rs.getInt("order_id"));
                row.put("username", rs.getString("username"));
                row.put("total_amount", rs.getDouble("total_amount"));
                row.put("status", rs.getString("status"));
                row.put("delivery_status", rs.getString("delivery_status"));
                orders.add(row);
            }
        }
    } catch(Exception e){ e.printStackTrace(); }
%>
<html>
<head>
    <style>
        body {background-color:#fef8f9; font-family: 'Arial', sans-serif; margin: 0; padding: 20px;}
        h2 {text-align:center; color:#ee4177; margin-bottom:30px;}
        table {width:100%; border-collapse:collapse; box-shadow:0 4px 12px rgba(0,0,0,0.1);}
        th, td {padding:12px; text-align:left; border-bottom:1px solid #ececec;}
        th {color:#e82f71; font-weight:600; font-size:1.1rem;}
        td {font-size:1rem;}
        button {padding:8px 15px; border:none; border-radius:5px; cursor:pointer; font-weight:600; }
        .confirm {background-color:#f6728d; color:#fff; margin-right:8px;}
        .ship {background-color:#ff7994; color:#fff;}
        .done {background-color:#7dcea0; color:#fff;}
    </style>
</head>
<body>
<h2>Quản lý đơn hàng</h2>
<table>
<thead>
<tr>
    <th>Mã ĐH</th><th>Khách hàng</th><th>Tổng tiền</th><th>Trạng thái</th><th>Giao hàng</th>
</tr>
</thead>
<tbody>
<%
    for(Map<String, Object> order : orders) {
%>
<tr>
    <td><%= order.get("order_id") %></td>
    <td><%= order.get("username") %></td>
    <td><%= String.format("%,.0f", (Double)order.get("total_amount")) %> ₫</td>
    <td><%= order.get("status") %></td>
    <td>
        <% String status = (String)order.get("status");
           String delivery = (String)order.get("delivery_status");
        %>
        <% if("Chờ xác nhận".equals(status)){ %>
            <form method="post" action="admin-orders" style="display:inline;">
                <input type="hidden" name="orderId" value="<%= order.get("order_id") %>"/>
                <button name="action" value="confirm-payment" class="confirm">Xác nhận thanh toán</button>
            </form>
        <% } else if("Đã thanh toán".equals(status) && "Chờ giao".equals(delivery)){ %>
            <form method="post" action="admin-orders" style="display:inline;">
                <input type="hidden" name="orderId" value="<%= order.get("order_id") %>"/>
                <button name="action" value="ship" class="ship">Bắt đầu giao hàng</button>
            </form>
        <% } else if("Đang giao".equals(delivery)) { %>
            <button class="done" disabled>Đang giao</button>
        <% } else { %>
            <button class="done" disabled>Hoàn tất</button>
        <% } %>
    </td>
</tr>
<%
    }
%>
</tbody>
</table>
</body>
</html>



