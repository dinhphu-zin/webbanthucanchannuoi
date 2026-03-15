package data.impl;

import data.dao.VoucherDao;
import data.driver.MySQLDriver; // Class kết nối DB của bạn
import model.Voucher;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class VoucherImpl implements VoucherDao {

    @Override
    public Voucher findByCode(String code) {
        // Tìm voucher theo mã, bất kể còn hạn hay không (Logic check hạn sẽ làm ở Servlet)
        String sql = "SELECT * FROM vouchers WHERE code = ?";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, code);
            ResultSet rs = sttm.executeQuery();

            if (rs.next()) {
                return new Voucher(
                        rs.getInt("id"),
                        rs.getString("code"),
                        rs.getDouble("discount_amount"),
                        rs.getDouble("min_order_value"),
                        rs.getInt("quantity"),
                        rs.getDate("start_date"),
                        rs.getDate("end_date"),
                        rs.getBoolean("status")
                );
            }
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null; // Không tìm thấy hoặc lỗi
    }

    @Override
    public void decreaseQuantity(String code) {
        // Chỉ trừ số lượng nếu số lượng > 0
        String sql = "UPDATE vouchers SET quantity = quantity - 1 WHERE code = ? AND quantity > 0";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, code);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void insertVoucher(Voucher v) {
        String sql = "INSERT INTO vouchers (code, discount_amount, min_order_value, quantity, start_date, end_date, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);

            sttm.setString(1, v.getCode());
            sttm.setDouble(2, v.getDiscountAmount());
            sttm.setDouble(3, v.getMinOrderValue());
            sttm.setInt(4, v.getQuantity());
            sttm.setDate(5, new Date(v.getStartDate().getTime()));
            sttm.setDate(6, new Date(v.getEndDate().getTime()));
            sttm.setBoolean(7, v.isStatus());

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<Voucher> findAll() {
        List<Voucher> list = new ArrayList<>();
        String sql = "SELECT * FROM vouchers ORDER BY id DESC";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();

            while (rs.next()) {
                list.add(new Voucher(
                        rs.getInt("id"),
                        rs.getString("code"),
                        rs.getDouble("discount_amount"),
                        rs.getDouble("min_order_value"),
                        rs.getInt("quantity"),
                        rs.getDate("start_date"),
                        rs.getDate("end_date"),
                        rs.getBoolean("status")
                ));
            }
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    @Override
    public void deleteVoucher(int id) {
        String sql = "DELETE FROM vouchers WHERE id = ?";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void updateVoucher(Voucher v) {
        String sql = "UPDATE vouchers SET code=?, discount_amount=?, min_order_value=?, quantity=?, start_date=?, end_date=?, status=? WHERE id=?";
        try {
            Connection con = MySQLDriver.getConnection();
            PreparedStatement sttm = con.prepareStatement(sql);

            sttm.setString(1, v.getCode());
            sttm.setDouble(2, v.getDiscountAmount());
            sttm.setDouble(3, v.getMinOrderValue());
            sttm.setInt(4, v.getQuantity());

            // Xử lý ngày tháng
            sttm.setDate(5, v.getStartDate() != null ? new Date(v.getStartDate().getTime()) : null);
            sttm.setDate(6, v.getEndDate() != null ? new Date(v.getEndDate().getTime()) : null);

            sttm.setBoolean(7, v.isStatus());
            sttm.setInt(8, v.getId()); // ID để tìm dòng cần sửa

            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(VoucherImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
}
