/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import data.dao.CategoryDao;
import data.driver.MySQLDriver;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Category;
import java.sql.ResultSet;

/**
 *
 * @author GIGABYTE
 */
public class CategoryImpl implements CategoryDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<Category> findAllCategory() {
        List<Category> listCategory = new ArrayList<>();
        String str = "select * from categories";
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int category_id = rs.getInt("category_id");
                String category_name = rs.getString("category_name");
                listCategory.add(new Category(category_id, category_name, str));
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listCategory;
    }
    @Override
public Category findCategory(int category_id) {
    String sql = "SELECT * FROM categories WHERE id = ?";

    try {
        PreparedStatement sttm = con.prepareStatement(sql);
        sttm.setInt(1, category_id);

        ResultSet rs = sttm.executeQuery();
        if (rs.next()) {
            return new Category(rs);
        }
    } catch (SQLException ex) {
        Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
    }
    return null;
}

    @Override
    public void insertCategory(String category_name) {
        String sql = "INSERT INTO categories (category_name) VALUES (?)";

        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, category_name);
            stmt.executeUpdate();
            System.out.println("Insert thành công!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteCategory(int category_id) {
    String sql = "DELETE FROM categories WHERE category_id = ?";

    try (PreparedStatement stmt = con.prepareStatement(sql)) {
        stmt.setInt(1, category_id);
        stmt.executeUpdate();
        System.out.println("Xóa thành công!");
    } catch (SQLException e) {
        e.printStackTrace();
    }
}


    @Override
    public void updateCategory(int category_id, String category_name, String newName) {
    String sql = "UPDATE categories SET category_name = ?, description = ? WHERE category_id = ?";

    try (PreparedStatement stmt = con.prepareStatement(sql)) {
        stmt.setString(1, newName);          // cập nhật tên mới
        stmt.setString(2, category_name);    // hoặc nếu bạn muốn cập nhật description
        stmt.setInt(3, category_id);         // khóa chính
        stmt.executeUpdate();
        System.out.println("Cập nhật thành công!");
    } catch (SQLException e) {
        e.printStackTrace();
    }
}

    @Override
   
    public int countCategories() {
        String sql = "SELECT COUNT(*) FROM categories";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }

    



}
