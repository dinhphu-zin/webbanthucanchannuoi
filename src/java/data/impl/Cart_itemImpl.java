package data.impl;

import data.dao.Cart_itemDao;
import data.driver.MySQLDriver;
import model.Cart_item;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.CartDetail;

public class Cart_itemImpl implements Cart_itemDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<Cart_item> findAllCart_item() {
        String sql = "SELECT * FROM cart_items";
        List<Cart_item> list = new ArrayList<>();

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();

            while (rs.next()) {
                list.add(new Cart_item(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(Cart_itemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    @Override
    public Cart_item findCart_item(int cart_item_id) {
        String sql = "SELECT * FROM cart_items WHERE cart_item_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_item_id);

            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Cart_item(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(Cart_itemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return null;
    }

    @Override
    public void insertCart_item(int cart_id, int product_id, int quantity) {
        String sql = "INSERT INTO cart_items(cart_id, product_id, quantity) VALUES (?, ?, ?)";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_id);
            sttm.setInt(2, product_id);
            sttm.setInt(3, quantity);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(Cart_itemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    

    @Override
    public void deleteCart_item(int cart_id,int product_id) {
        String sql = "DELETE FROM cart_items WHERE cart_id = ? and product_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_id);
            sttm.setInt(2, product_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(Cart_itemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<CartDetail> findCartItemsByCartId(int cart_id) {
        List<CartDetail> list = new ArrayList<>();
        String sql = "SELECT ci.cart_item_id, ci.product_id, ci.quantity, "
                + "p.name, p.image, p.price "
                + "FROM cart_items ci "
                + "JOIN products p ON ci.product_id = p.product_id "
                + "WHERE ci.cart_id = ?";

        try {
//            cart ni k laasy anhr ra duoc,  tao them 1 carrt item chạy lại coi
//            Connection con = MySQLDriver.getConnection(); co
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, cart_id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new CartDetail(
                        rs.getInt("cart_item_id"),
                        rs.getInt("product_id"),
                        rs.getString("name"),
                        rs.getString("image"),
                        rs.getDouble("price"),
                        rs.getInt("quantity")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Cart_item findItem(int cart_id, int product_id) {
        String sql = "SELECT * FROM cart_items WHERE cart_id = ? AND product_id = ?";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, cart_id);
            sttm.setInt(2, product_id);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Cart_item(
                        rs.getInt("cart_item_id"),
                        rs.getInt("cart_id"),
                        rs.getInt("product_id"),
                        rs.getInt("quantity")
                );
            }
        } catch (SQLException ex) {
            Logger.getLogger(Cart_itemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    
    public void updateItem(int cartId, int productId, int quantity) {
        String sql = "UPDATE cart_items SET quantity = ? WHERE cart_id = ? AND product_id = ?";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, cartId);
            ps.setInt(3, productId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
