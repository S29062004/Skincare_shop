/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.*;
import java.nio.file.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin-products")
@MultipartConfig
public class AdminProductServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:sqlserver://LAPTOP-QG6FDKJC:1433;databaseName=skincare_shop1;integratedSecurity=true;encrypt=false;trustServerCertificate=true;";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String, Object>> products = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(DB_URL);
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM products WHERE status = 1 ORDER BY product_id DESC")) {
            while (rs.next()) {
                Map<String, Object> p = new HashMap<>();
                p.put("id", rs.getInt("product_id"));
                p.put("name", rs.getString("product_name"));
                p.put("desc", rs.getString("description"));
                p.put("price", rs.getDouble("price"));
                p.put("img", rs.getString("image_url"));
                products.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.setAttribute("products", products);
        request.getRequestDispatcher("admin-products.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        String type = request.getParameter("type");
        boolean hasError = false;
        String errorMsg = null;

        try (Connection conn = DriverManager.getConnection(DB_URL)) {
            // Thêm mới sản phẩm
            if ("add".equals(type)) {
                String name = request.getParameter("name");
                String desc = request.getParameter("desc");
                String priceStr = request.getParameter("price");
                double price = 0;
                try { price = Double.parseDouble(priceStr); } catch (Exception e) {}

                Part img = request.getPart("images");
                String fileName = "";
                if (img != null && img.getSize() > 0 && img.getSubmittedFileName()!=null && !img.getSubmittedFileName().isEmpty()) {
                    fileName = Paths.get(img.getSubmittedFileName()).getFileName().toString();

                    // Upload bằng stream vào thư mục tạm Java
                    String tempDir = System.getProperty("java.io.tmpdir");
                    String imagesDir = tempDir + File.separator + "uploaded_images";
                    File dir = new File(imagesDir);
                    if (!dir.exists()) dir.mkdirs();

                    try (InputStream is = img.getInputStream();
                         FileOutputStream fos = new FileOutputStream(new File(dir, fileName))) {
                        byte[] buf = new byte[4096];
                        int n;
                        while ((n = is.read(buf)) != -1) fos.write(buf, 0, n);
                    } catch(Exception e){
                        hasError = true;
                        errorMsg = "Lỗi ghi file ảnh: " + e.getMessage();
                    }
                } else {
                    hasError = true;
                    errorMsg = "Vui lòng chọn ảnh sản phẩm!";
                }

                if (!hasError && name != null && !name.trim().isEmpty() &&
                        desc != null && !desc.trim().isEmpty() &&
                        price > 0 && !fileName.isEmpty()) {
                    PreparedStatement ps = conn.prepareStatement(
                        "INSERT INTO products (product_name, description, price, image_url) VALUES (?,?,?,?)");
                    ps.setString(1, name);
                    ps.setString(2, desc);
                    ps.setDouble(3, price);
                    ps.setString(4, fileName);
                    ps.executeUpdate();
                } else if (!hasError) {
                    hasError = true;
                    errorMsg = "Vui lòng nhập đầy đủ thông tin và chọn ảnh SP.";
                }
            }
            // --- BẮT ĐẦU PHẦN CODE CẦN THÊM ---
            
            // Cập nhật sản phẩm
            if ("update".equals(type)) {
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    String name = request.getParameter("name");
                    String desc = request.getParameter("desc");
                    String priceStr = request.getParameter("price");
                    String oldImg = request.getParameter("oldImg"); // Lấy tên ảnh cũ
                    double price = Double.parseDouble(priceStr);
                    
                    // Xử lý ảnh: Mặc định lấy ảnh cũ
                    String fileName = oldImg;
                    
                    // Kiểm tra xem người dùng có upload ảnh mới không
                    Part img = request.getPart("images");
                    if (img != null && img.getSize() > 0 && img.getSubmittedFileName() != null && !img.getSubmittedFileName().isEmpty()) {
                        // Logic upload giống phần Add
                        fileName = Paths.get(img.getSubmittedFileName()).getFileName().toString();
                        String tempDir = System.getProperty("java.io.tmpdir");
                        String imagesDir = tempDir + File.separator + "uploaded_images";
                        File dir = new File(imagesDir);
                        if (!dir.exists()) dir.mkdirs();

                        try (InputStream is = img.getInputStream();
                             FileOutputStream fos = new FileOutputStream(new File(dir, fileName))) {
                            byte[] buf = new byte[4096];
                            int n;
                            while ((n = is.read(buf)) != -1) fos.write(buf, 0, n);
                        }
                    }

                    // Thực hiện Update vào Database
                    PreparedStatement ps = conn.prepareStatement(
                        "UPDATE products SET product_name=?, description=?, price=?, image_url=? WHERE product_id=?");
                    ps.setString(1, name);
                    ps.setString(2, desc);
                    ps.setDouble(3, price);
                    ps.setString(4, fileName); // Dùng ảnh mới (nếu có) hoặc ảnh cũ
                    ps.setInt(5, id);
                    
                    ps.executeUpdate();
                    
                } catch (Exception e) {
                    hasError = true;
                    errorMsg = "Lỗi cập nhật: " + e.getMessage();
                    e.printStackTrace();
                }
            }
            
            // Xóa sản phẩm
            if ("delete".equals(type)) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            // SỬA: Thay DELETE bằng UPDATE status
            PreparedStatement ps = conn.prepareStatement("UPDATE products SET status = 0 WHERE product_id = ?");
            ps.setInt(1, id);
            ps.executeUpdate();
            
        } catch(Exception e){
            hasError = true;
            errorMsg = "Lỗi xóa sản phẩm: " + e.getMessage();
        }
    }
        } catch (Exception e) {
            hasError = true;
            errorMsg = "Có lỗi xảy ra khi thao tác với DB: " + e.getMessage();
        }

        if (hasError) {
            List<Map<String, Object>> products = new ArrayList<>();
            try (Connection conn = DriverManager.getConnection(DB_URL);
                 Statement st = conn.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM products ORDER BY product_id DESC")) {
                while (rs.next()) {
                    Map<String, Object> p = new HashMap<>();
                    p.put("id", rs.getInt("product_id"));
                    p.put("name", rs.getString("product_name"));
                    p.put("desc", rs.getString("description"));
                    p.put("price", rs.getDouble("price"));
                    p.put("img", rs.getString("image_url"));
                    products.add(p);
                }
            } catch (Exception ex) {}
            request.setAttribute("products", products);
            request.setAttribute("error", errorMsg);
            request.getRequestDispatcher("admin-products.jsp").forward(request, response);
        } else {
            response.sendRedirect("admin-products");
        }
    }
}