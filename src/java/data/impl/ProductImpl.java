/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Product;

/**
 *
 * @author GIGABYTE
 */
public class ProductImpl implements ProductDao {

    Connection con = MySQLDriver.getConnection();

    public List<Product> findAllProduct() {
        List<Product> listProduct = new ArrayList<>();
        Connection con = MySQLDriver.getConnection();
        String str = "select * from products";
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int product_id = rs.getInt("product_id");
                int id_category = rs.getInt("id_category");
                int quantity = rs.getInt("quantity");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                listProduct.add(new Product(product_id, id_category, quantity, image, name, price, status));
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;

    }

    @Override
    public Product findProduct(int product_id) {
        String sql = "select * from products where product_id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, product_id);
            ResultSet rs = sttm.executeQuery();
            if(rs.next())return new Product(rs);
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertProduct(int id_category, String name, String image, int quantity, double price, boolean status) {
        String sql = "INSERT INTO products (id_category, name, image, quantity, price, status)"
                + " VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);

            sttm.setInt(1, id_category);
            sttm.setString(2, name);     // Tự động xử lý dấu nháy đơn: Men's -> Men\'s
            sttm.setString(3, image);
            sttm.setInt(4, quantity);
            sttm.setDouble(5, price);
            sttm.setBoolean(6, status);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
     @Override
    public void deleteProduct(int product_id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, product_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void updateProduct(int product_id, int id_category, String name, String image, int quantity, double price, boolean status) {
String sql = "UPDATE products SET id_category = ?, name = ?, image = ?, quantity = ?, price = ?, status = ? WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id_category);
            sttm.setString(2, name);
            sttm.setString(3, image);
            sttm.setInt(4, quantity);
            sttm.setDouble(5, price);
            sttm.setBoolean(6, status);
            sttm.setInt(7, product_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

     @Override
    public void decreaseStock(int productId, int quantitySold) {
        String sqlUpdate = "UPDATE products SET quantity = quantity - ? WHERE product_id = ?";

        String sqlCheck = "UPDATE products SET status = false WHERE id = ? AND quantity <= 0";

        try {
            Connection con = MySQLDriver.getConnection();

            PreparedStatement ps1 = con.prepareStatement(sqlUpdate);
            ps1.setInt(1, quantitySold);
            ps1.setInt(2, productId);
            ps1.executeUpdate();

            PreparedStatement ps2 = con.prepareStatement(sqlCheck);
            ps2.setInt(1, productId);
            ps2.executeUpdate();
            

        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<Product> searchProducts(String keyword, int categoryId, double minPrice, double maxPrice, String sortType) {
        List<Product> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE status = 1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND name LIKE ? ");
            params.add("%" + keyword + "%");
        }

        if (categoryId > 0) {
            sql.append(" AND id_category = ? ");
            params.add(categoryId);
        }
        if (maxPrice > 0) {
            sql.append(" AND price BETWEEN ? AND ? ");
            params.add(minPrice);
            params.add(maxPrice);
        }

        if (sortType != null) {
            switch (sortType) {
                case "price_asc":
                    sql.append(" ORDER BY price ASC ");
                    break;
                case "price_desc":
                    sql.append(" ORDER BY price DESC ");
                    break;
                case "newest":
                    sql.append(" ORDER BY id DESC ");
                    break;
                default:
                    sql.append(" ORDER BY id DESC ");
            }
        }
        try {
            PreparedStatement sttm = con.prepareStatement(sql.toString());

            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    sttm.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    sttm.setInt(i + 1, (Integer) param);
                } else if (param instanceof Double) {
                    sttm.setDouble(i + 1, (Double) param);
                }
            }

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    @Override
    public void restoreStock(int productId, int quantityRestored) {
        String sql = "UPDATE products SET quantity = quantity + ?, status = 1 WHERE product_id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, quantityRestored);
            sttm.setInt(2, productId);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

}

