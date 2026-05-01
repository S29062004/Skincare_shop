/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
import util.ProductDAO;
import model.Product;
import java.util.List;
/**
 *
 * @author cps
 */
public class test {
    public static void main(String[] args) {
        System.out.println("=== TEST PRODUCT DAO ===\n");
        
        ProductDAO dao = new ProductDAO();
        
        // Test 1: getAllProducts
        List<Product> all = dao.getAllProducts();
        System.out.println("Total products: " + all.size());
        
        // Test 2: getNewProducts
        List<Product> newProd = dao.getNewProducts(5);
        System.out.println("New products: " + newProd.size());
        
        if (newProd.size() > 0) {
            Product p = newProd.get(0);
            System.out.println("  ID: " + p.getProductId());
            System.out.println("  Name: " + p.getProductName());
            System.out.println("  Price: " + p.getPrice());
        }
        
        // Test 3: getSaleProducts
        List<Product> saleProd = dao.getSaleProducts(5);
        System.out.println("Sale products: " + saleProd.size());
        
        System.out.println("\n✓ Test hoàn thành!");
    }
}
