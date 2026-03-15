/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;

public class Address {

    private int address_id;
    private int user_id;
    private String full_name;
    private String phone;
    private String address;
    private boolean is_default;

    public Address() {
    }

    // Constructor nhận ResultSet để map dữ liệu từ DB
    public Address(ResultSet rs) throws SQLException {
        this.address_id = rs.getInt("address_id");
        this.user_id = rs.getInt("user_id");
        this.full_name = rs.getString("full_name");
        this.phone = rs.getString("phone");
        this.address = rs.getString("address");
        this.is_default = rs.getBoolean("is_default");
    }

    public Address(int address_id, int user_id, String full_name, String phone, String address, boolean is_default) {
        this.address_id = address_id;
        this.user_id = user_id;
        this.full_name = full_name;
        this.phone = phone;
        this.address = address;
        this.is_default = is_default;
    }

    public int getAddress_id() {
        return address_id;
    }

    public void setAddress_id(int address_id) {
        this.address_id = address_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getFull_name() {
        return full_name;
    }

    public void setFull_name(String full_name) {
        this.full_name = full_name;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public boolean isIs_default() {
        return is_default;
    }

    public void setIs_default(boolean is_default) {
        this.is_default = is_default;
    }
}
