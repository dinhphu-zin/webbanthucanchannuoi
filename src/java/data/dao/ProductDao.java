/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Product;

/**
 *
 * @author GIGABYTE
 */
public interface ProductDao {

    public List<Product> findAllProduct();

    public Product findProduct(int product_id);

    public void insertProduct(int id_category, String name, String image, int quantity, double price, boolean status);

    public void deleteProduct(int product_id);

    public void updateProduct(int product_id, int id_category, String name, String image, int quantity, double price, boolean status);
    public void decreaseStock(int productId, int quantitySold);

    public List<Product> searchProducts(String keyword, int categoryId, double minPrice, double maxPrice, String sortType);

    public void restoreStock(int productId, int quantityRestored);

}
