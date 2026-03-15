/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

/**
 *
 * @author GIGABYTE
 */
import java.util.List;
import model.CartDetail;
import model.Cart_item;

public interface Cart_itemDao {

    public List<Cart_item> findAllCart_item();     // Lấy tất cả item trong giỏ

    public Cart_item findCart_item(int cart_item_id);
// Tìm 1 item theo ID

    public void insertCart_item(int cart_id, int product_id, int quantity); // Thêm sản phẩm vào giỏ

    

    public void deleteCart_item(int cart_id, int product_id); // Xoá item khỏi giỏ

    public List<CartDetail> findCartItemsByCartId(int cart_id);
    public void updateItem(int cartId, int productId, int quantity);
    
// Lấy tất cả item theo cart_id
    public Cart_item findItem(int cart_id,int product_id); // Lấy tất cả item theo cart_id
}
