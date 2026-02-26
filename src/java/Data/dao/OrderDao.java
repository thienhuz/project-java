package Data.dao;
import Model.Order;
import Model.OrderDetail;
import Model.ProductStat;
import java.util.List;

public interface OrderDao {
   
    public void insertOrder(Order order, List<OrderDetail> details);
    public List<Order> getAllOrders();
    public List<Order> getOrdersByUserId(int userId);
     public void updateStatus(int orderId, int status);
     public List<Order> getOrdersByStatus(int status);

}