package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import model.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class UserImpl implements UserDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public User findUser(String emailphone, String password) {
        String sql;

        if (emailphone.contains("@")) {
            sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        } else {
            sql = "SELECT * FROM users WHERE phone = ? AND password = ?";
        }

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, emailphone);
            sttm.setString(2, password);

            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return null;
    }

    @Override
    public User findUser(String emailphone) {
        String sql;

        if (emailphone.contains("@")) {
            sql = "SELECT * FROM users WHERE email = ?";
        } else {
            sql = "SELECT * FROM users WHERE phone = ?";
        }

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, emailphone);

            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return null;
    }

    @Override
    public void insertUser(String name, String email, String phone, String password, String birthday, String gender) {
        String sql = "INSERT INTO users(name, email, phone, password, birthday, gender, role) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, phone);
            sttm.setString(4, password);
            sttm.setString(5, birthday);
            sttm.setString(6, gender);
            sttm.setString(7, "user");   // default role

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<User> findAllUser() {
        String sql = "SELECT * FROM users";
        List<User> list = new ArrayList<>();

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new User(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public List<User> findById(int id) {
        List<User> lstUser = new ArrayList<>();
        String sql = "select * from users where id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                lstUser.add(new User(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return lstUser;
    }

    @Override
    public void deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void updateUser(int id, String name, String email, String phone) {
        String sql = "UPDATE users SET name=?, email=?, phone=? where id=?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, phone);

            sttm.setInt(4, id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void changePassword(int userId, String newPassword) {
        String sql = "UPDATE users SET password = ? WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, newPassword);
            sttm.setInt(2, userId);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<User> findAll(String keyword) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role != 'admin'";

        if (keyword != null && !keyword.isEmpty()) {
            sql += " AND (name LIKE ? OR email LIKE ? OR phone LIKE ?)";
        }

        try {
            PreparedStatement sttm = con.prepareStatement(sql);

            if (keyword != null && !keyword.isEmpty()) {
                String search = "%" + keyword + "%";
                sttm.setString(1, search);
                sttm.setString(2, search);
                sttm.setString(3, search);
            }

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new User(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    @Override
    public int countCustomers() {
        String sql = "SELECT COUNT(*) FROM users Where role != 'admin'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }

    @Override
    public List<User> findByid(int id) {
        List<User> lstUser = new ArrayList<>();
        String sql = "select * from users where id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                lstUser.add(new User(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return lstUser;
    }
}
