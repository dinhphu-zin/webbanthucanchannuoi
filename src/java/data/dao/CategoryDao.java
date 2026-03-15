/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Category;

/**
 *
 * @author GIGABYTE
 */
public interface CategoryDao {
    public List<Category> findAllCategory();
    public Category findCategory(int category_id);
    public void insertCategory(String category_name);
    public void deleteCategory(int category_id);
    public void updateCategory(int category_id, String category_name, String newName);
    public int countCategories();
    
}
