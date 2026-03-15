/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author GIGABYTE
 */
public class Product {

    int product_id, id_category, quantity;
    String image, name;
    double price;
    boolean status;
    
    public Product(int product_id, int id_category, int quantity, String image, String name, double price, boolean status) {
        this.product_id = product_id;
        this.id_category = id_category;
        this.quantity = quantity;
        this.image = image;
        this.name = name;
        this.price = price;
        this.status = status;
    }

    public Product(ResultSet rs) throws SQLException {
        this.product_id = rs.getInt("product_id");
        this.id_category = rs.getInt("id_category");
        this.quantity = rs.getInt("quantity");
        this.image = rs.getString("image");
        this.name = rs.getString("name");
        this.price = rs.getDouble("price");
        
    }
    
    public int getProduct_id() {
        return product_id;
    }
    
    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }
    
    public int getId_category() {
        return id_category;
    }
    
    public void setId_category(int id_category) {
        this.id_category = id_category;
    }
    
    public int getQuantity() {
        return quantity;
    }
    
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    
    public String getImage() {
        return image;
    }
    
    public void setImage(String image) {
        this.image = image;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }
    
    public boolean isStatus() {
        return status;
    }
    
    public void setStatus(boolean status) {
        this.status = status;
    }
    
}
