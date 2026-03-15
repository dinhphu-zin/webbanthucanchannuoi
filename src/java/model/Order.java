package model;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

public class Order {
    private int order_id;
    private int user_id;
    private int address_id;
    private double total_amount;
    private String status;
    private Timestamp created_at;

    public Order() {
    }

    // Constructor đầy đủ
    public Order(int order_id, int user_id, int address_id,
                 double total_amount, String status, Timestamp created_at) {
        this.order_id = order_id;
        this.user_id = user_id;
        this.address_id = address_id;
        this.total_amount = total_amount;
        this.status = status;
        this.created_at = created_at;
    }

    // Constructor tạo từ ResultSet
    public Order(ResultSet rs) throws SQLException {
        this.order_id = rs.getInt("order_id");
        this.user_id = rs.getInt("user_id");
        this.address_id = rs.getInt("address_id");
        this.total_amount = rs.getDouble("total_amount");
        this.status = rs.getString("status");
        this.created_at = rs.getTimestamp("created_at");
    }

    // Getters và Setters
    public int getOrder_id() {
        return order_id;
    }

    public void setOrder_id(int order_id) {
        this.order_id = order_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public int getAddress_id() {
        return address_id;
    }

    public void setAddress_id(int address_id) {
        this.address_id = address_id;
    }

    public double getTotal_amount() {
        return total_amount;
    }

    public void setTotal_amount(double total_amount) {
        this.total_amount = total_amount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getCreated_at() {
        return created_at;
    }

    public void setCreated_at(Timestamp created_at) {
        this.created_at = created_at;
    }
}
