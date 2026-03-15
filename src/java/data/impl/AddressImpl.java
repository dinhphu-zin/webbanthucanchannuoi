package data.impl;

import data.dao.AddressDao;
import data.driver.MySQLDriver;
import model.Address;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class AddressImpl implements AddressDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<Address> findAllAddress() {
        String sql = "SELECT * FROM addresses";
        List<Address> list = new ArrayList<>();

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();

            while (rs.next()) {
                list.add(new Address(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    @Override
    public Address findAddress(int address_id) {
        String sql = "SELECT * FROM addresses WHERE address_id = ?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, address_id);

            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Address(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return null;
    }

    @Override
    public List<Address> findAddressByUser(int user_id) {
        String sql = "SELECT * FROM addresses WHERE user_id = ?";
        List<Address> list = new ArrayList<>();

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, user_id);

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new Address(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    @Override
    public void updateAddress(int address_id, String full_name, String phone, String address, boolean is_default) {
        String sql = "UPDATE addresses SET full_name=?, phone=?, address=?, is_default=? WHERE address_id=?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, full_name);
            sttm.setString(2, phone);
            sttm.setString(3, address);
            sttm.setBoolean(4, is_default);
            sttm.setInt(5, address_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void deleteAddress(int address_id) {
        String sql = "DELETE FROM addresses WHERE address_id=?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, address_id);

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void setDefaultAddress(int user_id, int address_id) {
        try {
            // Bỏ default tất cả địa chỉ của user
            String sql1 = "UPDATE addresses SET is_default = FALSE WHERE user_id = ?";
            PreparedStatement sttm1 = con.prepareStatement(sql1);
            sttm1.setInt(1, user_id);
            sttm1.executeUpdate();

            // Đặt default địa chỉ được chọn
            String sql2 = "UPDATE addresses SET is_default = TRUE WHERE address_id = ?";
            PreparedStatement sttm2 = con.prepareStatement(sql2);
            sttm2.setInt(1, address_id);
            sttm2.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void insertAddress(int address_id, int user_id, String full_name, String phone,String address) {
        String sql = "INSERT INTO addresses(user_id, full_name, phone, address ) VALUES (?, ?, ?, ?)";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, user_id);
            sttm.setString(2, full_name);
            sttm.setString(3, phone);
            sttm.setString(4, address);
            
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(AddressImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

     
}
