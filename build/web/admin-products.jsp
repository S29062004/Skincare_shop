<%-- 
    Document   : admin-products
    Created on : Nov 5, 2025, 12:11:45 PM
    Author     : cps
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List, java.util.Map" %>
<%
    String role = (String) session.getAttribute("role");
    if (!"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Map<String,Object>> products = (List<Map<String,Object>>) request.getAttribute("products");
%>
<html>
<head>
    <title>Quản lý sản phẩm</title>
    <link href="https://fonts.googleapis.com/css?family=Quicksand:600,400&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Quicksand', Arial, sans-serif; background: #f8faff;}
        h2 { color:#f6728d; text-align:center; margin:24px 0;}
        .container { max-width:920px; margin:0 auto; padding:25px; background:#fff; border-radius:20px; box-shadow:0 4px 44px #ffc0cb44;}
        form { margin:0 0 40px 0; background:#fcf3f8; border-radius:14px; padding:24px 30px 18px 30px; box-shadow:0 4px 12px #ffbcd933;}
        label { font-weight:600; display:block; margin:8px 0 6px 0; }
        input, textarea {width:100%; padding:8px; border-radius:7px; border:1.2px solid #faa2c8a0; margin-bottom:13px;}
        button {padding:9px 34px; border:none; border-radius:8px; background: #f6728d; color:#fff; font-weight:700; cursor:pointer; margin-top:14px;}
        table {width:100%; border-collapse:collapse; margin-top:6px;}
        th, td {padding:12px 10px; border-bottom:1.3px solid #ffe0e6;}
        th {color:#e82f71; font-size:1.08rem;}
        td {font-size:1.04rem;}
        img.prod {width:62px; height:62px; border-radius:14px; object-fit:cover; box-shadow:0 2px 8px #ffbcd977;}
        .act-btn {background:#fff; border:1px solid #f6728d; color:#f6728d; padding:7px 16px;}
        .act-btn:hover { background:#f6728d; color:#fff;}
        .edit-form { background:#e8f8ff; border-radius:12px; margin-bottom:9px; padding:15px;}
        .cancel-btn {background:#959595; color:#fff;}
        .error-msg {color:red; font-size:1.01rem; padding:4px 0 7px 0;}
    </style>
</head>
<body>
<div class="container">
    <h2>Quản trị sản phẩm</h2>
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) { %>
        <div class="error-msg"><%= error %></div>
    <% } %>
    <form method="post" action="admin-products" enctype="multipart/form-data">
        <input type="hidden" name="type" value="add"/>
        <label>Tên sản phẩm</label>
        <input name="name" required/>
        <label>Giá</label>
        <input name="price" type="number" step="1000" required/>
        <label>Mô tả</label>
        <textarea name="desc"></textarea>
        <label>Ảnh sản phẩm</label>
        <input name="images" type="file" accept="image/*" required/>
        <button>Thêm mới</button>
    </form>
    <table>
        <thead>
        <tr>
            <th>Ảnh</th>
            <th>Tên sản phẩm</th>
            <th>Giá</th>
            <th>Mô tả</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <%
            for (Map<String,Object> p : products) {
                String pid = String.valueOf(p.get("id"));
                String edit = request.getParameter("edit");
                if (edit != null && edit.equals(pid)) {
        %>
        <tr>
            <td colspan="5">
                <form class="edit-form" method="post" action="admin-products" enctype="multipart/form-data">
                    <input type="hidden" name="type" value="update">
                    <input type="hidden" name="id" value="<%= p.get("id") %>">
                    <input type="hidden" name="oldImg" value="<%= p.get("img") %>"/>
                    <label>Tên</label><input name="name" value="<%= p.get("name") %>" required>
                    <label>Giá</label><input name="price" value="<%= p.get("price") %>" type="number" step="1000" required>
                    <label>Mô tả</label><textarea name="desc"><%= p.get("desc") %></textarea>
                    <label>Đổi ảnh (bỏ qua nếu giữ ảnh cũ)</label>
                    <input name="images" type="file" accept="image/*">
                    <button>Cập nhật</button>
                    <a class="act-btn cancel-btn" href="admin-products">Thoát</a>
                </form>
            </td>
        </tr>
        <%
                } else {
        %>
        <tr>
            <td>
                <% if(p.get("img") != null && !"".equals(p.get("img"))) { %>
                <img src="images/<%= p.get("img") %>" class="prod" onerror="this.src='images/no-image.png'">
                <% } else { %>
                <img src="images/no-image.png" class="prod">
                <% } %>
            </td>
            <td><%= p.get("name") %></td>
            <td><%= String.format("%,.0f", p.get("price")) %> ₫</td>
            <td><%= p.get("desc") %></td>
            <td style="vertical-align:middle;">
                <form style="display:inline;" method="get" action="admin-products">
                    <input type="hidden" name="edit" value="<%= p.get("id") %>"/>
                    <button type="submit" class="act-btn">Sửa</button>
                </form>
                <form style="display:inline;" method="post" action="admin-products" onsubmit="return confirm('Xóa sản phẩm này?');">
                    <input type="hidden" name="type" value="delete"/>
                    <input type="hidden" name="id" value="<%= p.get("id") %>">
                    <button class="act-btn" style="background:#fff4f4;color:#f6728d;border:1.5px solid #f6728d;">Xóa</button>
                </form>
            </td>
        </tr>
        <%   }
           }
        %>
        </tbody>
    </table>
</div>
</body>
</html>




