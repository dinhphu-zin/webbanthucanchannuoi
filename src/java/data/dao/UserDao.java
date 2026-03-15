/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.User;

/**
 *
 * @author Admin
 */
public interface UserDao {

    public User findUser(String emailphone, String password);

    public User findUser(String emailphone);

    public void insertUser(String name, String email, String phone, String password, String birthday, String gender);

    public List<User> findAllUser();

    public List<User> findByid(int id);

    public void deleteUser(int id);

    public void updateUser(int id, String name, String email, String phone);
    public void changePassword(int userId, String newPassword);

    public List<User> findAll(String keyword);
    
    public int countCustomers();


}
