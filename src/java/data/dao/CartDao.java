/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Cart;

/**
 *
 * @author GIGABYTE
 */
public interface CartDao {
    
    public List<Cart> findAllCart();
    
    public Cart findCart(int Cart_id);
    
    public Cart findCartByUserId(int user_id); // Hàm này rất quan trọng để check xem user có giỏ chưa
    
    // --- SỬA DÒNG NÀY ---
    // Thay vì truyền Cart_id, hãy truyền user_id để tạo giỏ cho user đó
    public int insertCart(int user_id); 
    
    public void deleteCart(int Cart_id);
    
    public void updateCart(int Cart_id, int user_id);
}
