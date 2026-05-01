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
import jakarta.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;  
import java.util.Map;
import model.CartItem;
import model.Product;
import util.ProductDAO;

/**
 *
 * @author cps
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        
        @SuppressWarnings("unchecked")
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }
        
        switch (action) {
            case "add":
                addToCart(request, cart);
                response.sendRedirect("cart.jsp");
                break;
            case "update":
                updateCart(request, cart);
                response.sendRedirect("cart.jsp");
                break;
            case "remove":
                removeFromCart(request, cart);
                response.sendRedirect("cart.jsp");
                break;
            case "clear":
                cart.clear();
                response.sendRedirect("cart.jsp");
                break;
            case "checkout":
                checkout(request, response, cart, session);
                break;
            default:
                response.sendRedirect("cart.jsp");
                break;
        }
    }
    
    private void addToCart(HttpServletRequest request, Map<Integer, CartItem> cart) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        if (cart.containsKey(productId)) {
            CartItem item = cart.get(productId);
            item.setQuantity(item.getQuantity() + quantity);
        } else {
            Product product = productDAO.getProductById(productId);
            if (product != null) {
                cart.put(productId, new CartItem(product, quantity));
            }
        }
    }
    
    private void updateCart(HttpServletRequest request, Map<Integer, CartItem> cart) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        if (quantity > 0) {
            if (cart.containsKey(productId)) {
                cart.get(productId).setQuantity(quantity);
            }
        } else {
            cart.remove(productId);
        }
    }
    
    private void removeFromCart(HttpServletRequest request, Map<Integer, CartItem> cart) {
        int productId = Integer.parseInt(request.getParameter("productId"));
        cart.remove(productId);
    }
    
    private void checkout(HttpServletRequest request, HttpServletResponse response,
                         Map<Integer, CartItem> cart, HttpSession session)
            throws ServletException, IOException {
        
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        if (cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }
}
