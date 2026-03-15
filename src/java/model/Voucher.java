/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.Date;

import java.sql.ResultSet;
import java.sql.SQLException;



public class Voucher {
    private int id;
    private String code;
    private double discountAmount;
    private double minOrderValue;
    private int quantity;
    private Date startDate;
    private Date endDate;
    private boolean  status;

    public Voucher(int id, String code, double discountAmount, double minOrderValue, int quantity, Date startDate, Date endDate, boolean status) {
        this.id = id;
        this.code = code;
        this.discountAmount = discountAmount;
        this.minOrderValue = minOrderValue;
        this.quantity = quantity;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
    }
    
    
    

    public Voucher(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.code = rs.getString("code");
        this.discountAmount = rs.getDouble("discount_amount");
        this.minOrderValue = rs.getDouble("min_order_value");
        this.quantity = rs.getInt("quantity");
        this.startDate = rs.getDate("start_date");
        this.endDate = rs.getDate("end_date");
        this.status = rs.getBoolean("status");
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public double getDiscountAmount() {
        return discountAmount;
    }

    public void setDiscountAmount(double discountAmount) {
        this.discountAmount = discountAmount;
    }

    public double getMinOrderValue() {
        return minOrderValue;
    }

    public void setMinOrderValue(double minOrderValue) {
        this.minOrderValue = minOrderValue;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
    
    
    

}
