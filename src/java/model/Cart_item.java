/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author GIGABYTE
 */

import java.sql.ResultSet;
import java.sql.SQLException;

public class Cart_item {

    private int cart_item_id;
    private int cart_id;
    private int product_id;
    private int quantity;

    public Cart_item() {
    }

    // Constructor nhận ResultSet (dùng để map từ DB)
    public Cart_item(ResultSet rs) throws SQLException {
        this.cart_item_id = rs.getInt("cart_item_id");
        this.cart_id = rs.getInt("cart_id");
        this.product_id = rs.getInt("product_id");
        this.quantity = 1;
    }

    public Cart_item(int cart_item_id, int cart_id, int product_id, int quantity) {
        this.cart_item_id = cart_item_id;
        this.cart_id = cart_id;
        this.product_id = product_id;
        this.quantity = quantity;
    }

    public int getCart_item_id() {
        return cart_item_id;
    }

    public void setCart_item_id(int cart_item_id) {
        this.cart_item_id = cart_item_id;
    }

    public int getCart_id() {
        return cart_id;
    }

    public void setCart_id(int cart_id) {
        this.cart_id = cart_id;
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
    
}

