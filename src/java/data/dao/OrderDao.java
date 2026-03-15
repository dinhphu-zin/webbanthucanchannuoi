package data.dao;

import java.util.List;
import model.Order;

public interface OrderDao {

    public int createOrder(Order order);

    public List<Order> findAll();

    public List<Order> findByUserId(int userId);

    public Order findById(int orderId);

    public void updateStatus(int orderId, String status);
    public int countOrdersThisMonth();
    public double sumRevenueThisMonth();
    public List<Order> findRecentOrders();
    
}
