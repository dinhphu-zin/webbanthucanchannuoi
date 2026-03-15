/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Address;

public interface AddressDao {

    List<Address> findAllAddress();          // Lấy toàn bộ địa chỉ

    Address findAddress(int address_id);     // Tìm địa chỉ theo ID

    List<Address> findAddressByUser(int user_id); // Lấy danh sách địa chỉ theo user

    void insertAddress(int address_id,int user_id, String full_name, String phone,String address);

    void updateAddress(int address_id, String full_name, String phone, String address, boolean is_default);

    void deleteAddress(int address_id);

    void setDefaultAddress(int user_id, int address_id); 
    
    // Đặt địa chỉ mặc định, đồng thời bỏ default của những địa chỉ khác

}