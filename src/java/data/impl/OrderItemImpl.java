package data.impl;

import data.dao.OrderItemDao;
import data.driver.MySQLDriver;
import model.OrderItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class OrderItemImpl implements OrderItemDao {
    Connection con = MySQLDriver.getConnection();

    @Override
    public void insertOrderItem(OrderItem item) {
        String sql = "INSERT INTO order_items(order_id, product_id, quantity, price) VALUES(?, ?, ?, ?)";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, item.getOrder_id());
            sttm.setInt(2, item.getProduct_id());
            sttm.setInt(3, item.getQuantity());
            sttm.setDouble(4, item.getPrice());
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(OrderItemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public List<OrderItem> findByOrderId(int orderId) {
        List<OrderItem> list = new ArrayList<>();
        String sql = "SELECT oi.*, p.name, p.image "
                + "FROM order_items oi "
                + "JOIN products p ON oi.product_id = p.product_id "
                + "WHERE oi.order_id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, orderId);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem(rs);
                // Set thêm thông tin phụ
                item.setProductName(rs.getString("name"));
                item.setProductImage(rs.getString("image"));
                list.add(item);
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderItemImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
}
