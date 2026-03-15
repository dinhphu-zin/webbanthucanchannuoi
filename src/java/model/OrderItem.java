/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderItem {

    private int order_item_id;
    private int order_id;
    private int product_id;
    private int quantity;
    private double price;//giá  tại thời điêmt muamuamua
    private String productName;
    private String productImage;

    public OrderItem() {
    }

    public OrderItem(int order_item_id, int order_id, int product_id, int quantity, double price, String productName, String productImage) {
        this.order_item_id = order_item_id;
        this.order_id = order_id;
        this.product_id = product_id;
        this.quantity = quantity;
        this.price = price;
        this.productName = productName;
        this.productImage = productImage;
    }

    

    // Constructor dùng ResultSet (giống các model khác của bạn)
    public OrderItem(ResultSet rs) throws SQLException {
        this.order_item_id = rs.getInt("order_item_id");
        this.order_id = rs.getInt("order_id");
        this.product_id = rs.getInt("product_id");
        this.quantity = rs.getInt("quantity");
        this.price = rs.getDouble("price");
    }

    public int getOrder_item_id() {
        return order_item_id;
    }

    public void setOrder_item_id(int order_item_id) {
        this.order_item_id = order_item_id;
    }

    public int getOrder_id() {
        return order_id;
    }

    public void setOrder_id(int order_id) {
        this.order_id = order_id;
    }

    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductImage() {
        return productImage;
    }

    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }

    
}
