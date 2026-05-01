/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;
import java.sql.Timestamp;
/**
 *
 * @author cps
 */
public class Product {
    private int productId;
    private String productName;
    private int categoryId;
    private String categoryName;
    private String description;
    private double price;
    private Double discountPrice;
    private String imageUrl;
    private int stockQuantity;
    private boolean isNew;
    private boolean isSale;
    private Timestamp createdAt;
    
    public Product() {}
    
    public Product(int productId, String productName, int categoryId, String description, 
                   double price, Double discountPrice, String imageUrl, int stockQuantity,
                   boolean isNew, boolean isSale) {
        this.productId = productId;
        this.productName = productName;
        this.categoryId = categoryId;
        this.description = description;
        this.price = price;
        this.discountPrice = discountPrice;
        this.imageUrl = imageUrl;
        this.stockQuantity = stockQuantity;
        this.isNew = isNew;
        this.isSale = isSale;
    }
    
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }
    
    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }
    
    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    
    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public Double getDiscountPrice() { return discountPrice; }
    public void setDiscountPrice(Double discountPrice) { this.discountPrice = discountPrice; }
    
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    
    public int getStockQuantity() { return stockQuantity; }
    public void setStockQuantity(int stockQuantity) { this.stockQuantity = stockQuantity; }
    
    public boolean isNew() { return isNew; }
    public void setNew(boolean isNew) { this.isNew = isNew; }
    
    public boolean isSale() { return isSale; }
    public void setSale(boolean isSale) { this.isSale = isSale; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    public double getDisplayPrice() {
        return (discountPrice != null && discountPrice > 0) ? discountPrice : price;
    }
    
    public boolean hasDiscount() {
        return discountPrice != null && discountPrice > 0 && discountPrice < price;
    }
    
    public int getDiscountPercentage() {
        if (hasDiscount()) {
            return (int) (((price - discountPrice) / price) * 100);
        }
        return 0;
    }
}
 