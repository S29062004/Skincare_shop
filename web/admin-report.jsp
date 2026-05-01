<%-- 
    Document   : admin-report
    Updated on : Nov 26, 2025
    Author     : GemAI & cps
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*,java.text.*,java.time.*,java.time.format.*" %>
<%
    // Lấy dữ liệu từ Servlet
    List<Double> dailyRevenue = (List<Double>) request.getAttribute("dailyRevenue");
    List<Double> monthlyRevenue = (List<Double>) request.getAttribute("monthlyRevenue");
    List<Double> yearlyRevenue = (List<Double>) request.getAttribute("yearlyRevenue");
    List<Map<String,Object>> bestProducts = (List<Map<String,Object>>) request.getAttribute("bestProducts");
    List<Map<String,Object>> topCustomers = (List<Map<String,Object>>) request.getAttribute("topCustomers"); // MỚI
    
    int orderCount = (request.getAttribute("orderCount")!=null) ? ((Integer)request.getAttribute("orderCount")).intValue() : 0;
    int newCustomerCount = (request.getAttribute("newCustomerCount")!=null) ? ((Integer)request.getAttribute("newCustomerCount")).intValue() : 0;

    // --- XỬ LÝ THỜI GIAN ---
    LocalDate today = LocalDate.now();
    int currentYear = today.getYear();
    DateTimeFormatter dayFormatter = DateTimeFormatter.ofPattern("dd/MM");
    
    List<String> dayLabels = new ArrayList<>();
    if (dailyRevenue != null) {
        for (int i = dailyRevenue.size() - 1; i >= 0; i--) {
            dayLabels.add(0, "'" + today.minusDays(i).format(dayFormatter) + "'");
        }
    }

    List<String> monthLabels = new ArrayList<>();
    if (monthlyRevenue != null) {
        for (int i = monthlyRevenue.size() - 1; i >= 0; i--) {
            monthLabels.add(0, "'Thg " + today.minusMonths(i).getMonthValue() + "'");
        }
    }

    List<String> yearLabels = new ArrayList<>();
    if (yearlyRevenue != null) {
        for (int i = 0; i < yearlyRevenue.size(); i++) {
            yearLabels.add("'Năm " + (currentYear - i) + "'");
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Dashboard Quản Trị</title>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <style>
        :root {
            --primary-pink: #f6728d;
            --light-pink: #fff0f5;
            --dark-text: #4a4a4a;
            --shadow: 0 10px 30px rgba(246, 114, 141, 0.15);
        }
        body { background: #fdfbfd; font-family: 'Nunito', sans-serif; color: var(--dark-text); margin: 0; padding: 20px; }
        .report { max-width: 1100px; margin: 20px auto; }
        .stat-row { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; margin-bottom: 40px; }
        .stat-block { background: white; border-radius: 20px; padding: 30px; text-align: center; box-shadow: var(--shadow); transition: transform 0.3s ease; border: 1px solid #ffeef2; position: relative; overflow: hidden; }
        .stat-block:hover { transform: translateY(-5px); }
        .stat-block::before { content: ""; position: absolute; top: 0; left: 0; width: 6px; height: 100%; background: var(--primary-pink); }
        .stat-value { font-size: 3.5rem; color: var(--primary-pink); font-weight: 800; line-height: 1; margin-bottom: 10px; }
        .stat-label { font-size: 1.1rem; color: #999; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; }
        .charts-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 30px; margin-bottom: 40px; }
        .chart-container { background: white; border-radius: 20px; padding: 25px; box-shadow: var(--shadow); border: 1px solid #f0f0f0; }
        .chart-title { font-weight: 700; color: #333; font-size: 1.1rem; margin-bottom: 20px; padding-bottom: 15px; border-bottom: 2px solid #fceef3; display: flex; align-items: center; }
        .chart-title::before { content: "•"; color: var(--primary-pink); font-size: 2rem; margin-right: 10px; line-height: 0.5; }
        .best-section { background: white; border-radius: 20px; padding: 30px; box-shadow: var(--shadow); margin-bottom: 30px; } /* Mới thêm margin-bottom */
        .best-list { list-style: none; padding: 0; margin: 0; }
        .best-list li { padding: 15px 0; border-bottom: 1px dashed #eee; display: flex; align-items: center; justify-content: space-between; }
        .best-list li:last-child { border-bottom: none; }
        .prod-name { font-weight: 700; color: #333; font-size: 1.05rem; }
        .prod-id { color: #aaa; font-size: 0.9rem; margin-left: 8px; }
        .sales-badge { background: var(--light-pink); color: var(--primary-pink); padding: 6px 15px; border-radius: 20px; font-weight: 700; font-size: 0.9rem; }
        
        /* CSS MỚI CHO BẢNG KHÁCH HÀNG */
        .vip-table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .vip-table th { text-align: left; color: #ad6c87; padding: 10px; border-bottom: 2px solid #fff0f5; }
        .vip-table td { padding: 12px 10px; border-bottom: 1px dashed #eee; color: #555; }
        .rank-badge { background: #f6728d; color: white; width: 24px; height: 24px; display: inline-flex; align-items: center; justify-content: center; border-radius: 50%; font-size: 12px; font-weight: bold; }
        .money-highlight { color: #f6728d; font-weight: 700; }

        @media (max-width: 768px) {
            .stat-row { grid-template-columns: 1fr; }
            .charts-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

  <div class="report">
    <div class="stat-row">
      <div class="stat-block">
        <div class="stat-value"><%= orderCount %></div>
        <div class="stat-label">Tổng đơn hàng</div>
      </div>
      <div class="stat-block">
        <div class="stat-value"><%= newCustomerCount %></div>
        <div class="stat-label">Khách hàng mới</div>
      </div>
    </div>

    <div class="charts-grid">
      <div class="chart-container">
        <div class="chart-title">Doanh thu 7 ngày qua</div>
        <% if (dailyRevenue != null && !dailyRevenue.isEmpty()) { %>
            <canvas id="dailyRevenueChart"></canvas>
        <% } else { %>
            <div style="text-align:center; color:#999; padding: 40px;">Chưa có dữ liệu</div>
        <% } %>
      </div>

      <div class="chart-container">
        <div class="chart-title">Doanh thu 6 tháng gần nhất</div>
        <% if (monthlyRevenue != null && !monthlyRevenue.isEmpty()) { %>
            <canvas id="monthlyRevenueChart"></canvas>
        <% } else { %>
            <div style="text-align:center; color:#999; padding: 40px;">Chưa có dữ liệu</div>
        <% } %>
      </div>

      <div class="chart-container">
        <div class="chart-title">Doanh thu theo năm</div>
        <% if (yearlyRevenue != null && !yearlyRevenue.isEmpty()) { %>
            <div style="max-width: 250px; margin: 0 auto;">
                <canvas id="yearlyRevenueChart"></canvas>
            </div>
        <% } else { %>
            <div style="text-align:center; color:#999; padding: 40px;">Chưa có dữ liệu</div>
        <% } %>
      </div>
    </div>

    <div class="best-section">
        <div class="chart-title" style="border:none; margin-bottom:10px;">🏆 Top sản phẩm bán chạy</div>
        <ul class="best-list">
        <% if (bestProducts != null && !bestProducts.isEmpty()) {
            for(Map<String,Object> prod: bestProducts) { %>
            <li>
                <div>
                    <span class="prod-name"><%= prod.get("product_name") %></span>
                    <span class="prod-id">#<%= prod.get("product_id") %></span>
                </div>
                <span class="sales-badge"><%= prod.get("qty") %> đã bán</span>
            </li>
        <% } } else { %>
            <li style="justify-content: center; color:#999;">Chưa có sản phẩm nào bán chạy.</li>
        <% } %>
        </ul>
    </div>

    <div class="best-section">
        <div class="chart-title" style="border:none; margin-bottom:10px;">👑 Khách hàng thân thiết (Top 5)</div>
        <% if (topCustomers != null && !topCustomers.isEmpty()) { %>
        <table class="vip-table">
            <thead>
                <tr>
                    <th style="width: 50px;">#</th>
                    <th>Khách hàng</th>
                    <th>Số đơn</th>
                    <th style="text-align: right;">Tổng chi tiêu</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    int rank = 1;
                    for (Map<String, Object> cus : topCustomers) { 
                %>
                <tr>
                    <td><span class="rank-badge"><%= rank++ %></span></td>
                    <td>
                        <div style="font-weight: 600; color:#333;"><%= cus.get("name") %></div>
                        <div style="font-size: 13px; color: #999;"><%= cus.get("email") %></div>
                    </td>
                    <td><%= cus.get("order_count") %></td>
                    <td style="text-align: right;" class="money-highlight">
                        <%= String.format("%,.0f", (Double)cus.get("total_spent")) %> ₫
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <p style="text-align: center; color: #999; padding: 20px;">Chưa có dữ liệu khách hàng.</p>
        <% } %>
    </div>
    </div>

  <script>
    // --- GIỮ NGUYÊN PHẦN SCRIPT BIỂU ĐỒ CŨ ---
    <% if (dailyRevenue != null && !dailyRevenue.isEmpty()) { %>
    const ctxDaily = document.getElementById('dailyRevenueChart').getContext('2d');
    const gradientDaily = ctxDaily.createLinearGradient(0, 0, 0, 400);
    gradientDaily.addColorStop(0, 'rgba(246, 114, 141, 0.5)'); 
    gradientDaily.addColorStop(1, 'rgba(246, 114, 141, 0.0)'); 

    new Chart(ctxDaily, {
        type: 'line',
        data: {
            labels: [<%= String.join(",", dayLabels) %>],
            datasets:[{
                label: 'Doanh thu (VNĐ)',
                data: [<% for(int i=0;i<dailyRevenue.size();i++){ %><%= dailyRevenue.get(i) %><% if(i<dailyRevenue.size()-1){%>, <%}%><%}%>],
                borderColor: '#f6728d', backgroundColor: gradientDaily, borderWidth: 3, pointBackgroundColor: '#fff',
                pointBorderColor: '#f6728d', pointRadius: 4, pointHoverRadius: 6, fill: true, tension: 0.4
            }]
        },
        options: { plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, grid: { borderDash: [2, 4] } }, x: { grid: { display: false } } } }
    });
    <% } %>

    <% if (monthlyRevenue != null && !monthlyRevenue.isEmpty()) { %>
    new Chart(document.getElementById('monthlyRevenueChart').getContext('2d'), {
        type: 'bar',
        data: {
            labels: [<%= String.join(",", monthLabels) %>],
            datasets:[{
                label: 'Doanh thu',
                data:[<% for(int i=0;i<monthlyRevenue.size();i++){ %><%= monthlyRevenue.get(i) %><% if(i<monthlyRevenue.size()-1){%>, <%}%><%}%>],
                backgroundColor: '#f6728d', borderRadius: 5, barThickness: 20
            }]
        },
        options: { plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, grid: { borderDash: [2, 4] } }, x: { grid: { display: false } } } }
    });
    <% } %>

    <% if (yearlyRevenue != null && !yearlyRevenue.isEmpty()) { %>
    new Chart(document.getElementById('yearlyRevenueChart').getContext('2d'), {
        type: 'doughnut',
        data: {
            labels: [<%= String.join(",", yearLabels) %>],
            datasets: [{
                label: 'Doanh thu',
                data:[<% for(int i=0;i<yearlyRevenue.size();i++){ %><%= yearlyRevenue.get(i) %><% if(i<yearlyRevenue.size()-1){%>, <%}%><%}%>],
                backgroundColor: ['#f6728d', '#ffbcec', '#e3e3e3'], borderWidth: 0, hoverOffset: 4
            }]
        },
        options: { cutout: '70%', plugins: { legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20 } } } }
    });
    <% } %>
  </script>
</body>
</html>