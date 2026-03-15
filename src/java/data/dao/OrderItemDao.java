package data.dao;

import java.util.List;
import model.OrderItem;

public interface OrderItemDao {

    public void insertOrderItem(OrderItem item);

    public List<OrderItem> findByOrderId(int orderId);
}
