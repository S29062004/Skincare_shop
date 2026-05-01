/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Product;
import util.ProductDAO;

/**
 *
 * @author cps
 */
@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Fix lỗi font chữ tiếng Việt khi tìm kiếm
        request.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "detail":
                showProductDetail(request, response);
                break;
            case "category":
                showProductsByCategory(request, response);
                break;
            case "search":
                searchProducts(request, response);
                break;
            default:
                listProductsPaginated(request, response); // Sử dụng hàm phân trang mới
                break;
        }
    }
    
    // --- HÀM MỚI: HIỂN THỊ DANH SÁCH CÓ PHÂN TRANG ---
    private void listProductsPaginated(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Cấu hình
        int pageSize = 9; // 9 sản phẩm mỗi trang
        int page = 1;
        
        // 2. Lấy trang hiện tại từ URL
        String pageStr = request.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        // 3. Lấy dữ liệu từ DAO
        List<Product> products = productDAO.getProductsByPage(page, pageSize);
        int totalProducts = productDAO.getTotalProducts();
        
        // 4. Tính tổng số trang
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);
        
        // 5. Gửi dữ liệu sang JSP
        request.setAttribute("products", products);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
    
    // Các hàm cũ giữ nguyên
    private void showProductDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(productId);
        request.setAttribute("product", product);
        request.getRequestDispatcher("product-detail.jsp").forward(request, response);
    }
    
    private void showProductsByCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int categoryId = Integer.parseInt(request.getParameter("id"));
        List<Product> products = productDAO.getProductsByCategory(categoryId);
        request.setAttribute("products", products);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
    
    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        // Fix lỗi font tìm kiếm
        if (keyword != null) {
            // keyword = new String(keyword.getBytes("ISO-8859-1"), "UTF-8"); // Bỏ comment dòng này nếu vẫn lỗi font
        }
        List<Product> products = productDAO.searchProducts(keyword);
        request.setAttribute("products", products);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
}