/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import data.impl.AddressImpl;
import data.impl.CartImpl;
import data.impl.Cart_itemImpl;
import data.impl.CategoryImpl;
import data.impl.OrderImpl;
import data.impl.OrderItemImpl;
import data.impl.ProductImpl;
import data.impl.UserImpl;
import data.impl.VoucherImpl;

/**
 *
 * @author GIGABYTE
 */
public class Database {

    public static CategoryDao getCategoryDao() {
        return new CategoryImpl();
    }

    public static ProductDao getProductDao() {
        return new ProductImpl();
    }

    public static UserDao getUserDao() {
        return new UserImpl();
    }

    public static CartDao getCartDao() {
        return new CartImpl();
    }

    public static Cart_itemDao getCart_itemDao() {
        return new Cart_itemImpl();
    }
    public static OrderDao getOrderDao() {
        return new OrderImpl();
    }

    public static OrderItemDao getOrderItemDao() {
        return new OrderItemImpl();
    }
     public static AddressDao getAddressDao() {
        return new AddressImpl();
    }
     public static VoucherDao getVoucherDao() {
        return new VoucherImpl() {
        };
    }


}
