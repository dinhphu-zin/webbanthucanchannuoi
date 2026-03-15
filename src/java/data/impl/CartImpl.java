package data.impl;

import data.dao.CartDao;
import data.driver.MySQLDriver;
import model.Cart;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class CartImpl implements CartDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<Cart> findAllCart() {
        String sql = "SELECT * FROM cart";
        List<Cart> list = new ArrayList<>();

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();

            while (rs.next()) {
                list.add(new Cart(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    @Override
    public Cart findCart(int cart_id) {
        String sql = "SELECT * FROM cart WHERE cart_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_id);

            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Cart(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return null;
    }

    @Override
    public int insertCart(int user_id) {
        String sql = "INSERT INTO cart(user_id) VALUES (?)";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, user_id);
            int row = sttm.executeUpdate();
            if (row > 0) {
                ResultSet rs = sttm.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }

    @Override
    public void deleteCart(int cart_id) {
        String sql = "DELETE FROM cart WHERE cart_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void updateCart(int cart_id, int user_id) {
        String sql = "UPDATE cart SET user_id = ? WHERE cart_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, user_id);
            sttm.setInt(2, cart_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public Cart findCartByUserId(int user_id) {
        String sql = "SELECT * FROM cart WHERE user_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, user_id);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Cart(rs);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CartImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
}
