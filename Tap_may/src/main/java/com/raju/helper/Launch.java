package com.raju.helper;

import java.sql.Timestamp;
import java.util.List;

import com.raju.DAOImpl.OrderItemDAOImpl;
import com.raju.DAOImpl.OrdersDAOImpl;
import com.raju.DAOImpl.UserDAOImpl;
import com.raju.model.OrderItem;
import com.raju.model.Orders;
import com.raju.model.User;

public class Launch {

	public static void main(String[] args) {
		
//		public Orders( int userId, int restaurantId, Timestamp orderDate, double totalAmount, String status,
//				String paymentMode, String address) {
//			super();
//			this.userId = userId;
//			this.restaurantId = restaurantId;
//			this.orderDate = orderDate;
//			this.totalAmount = totalAmount;
//			this.status = status;
//			this.paymentMode = paymentMode;
//			this.address = address;
//		}
		OrdersDAOImpl impl = new OrdersDAOImpl();
		Orders orders = new Orders(1, 2, null, 2500, "upi", "cash", "btm");
		int id = impl.addOrders(orders);
		
//		public OrderItem(int orderItemId, int orderId, int menuId, int quantity, double totalPrice) {
//			super();
//			this.orderItemId = orderItemId;
//			this.orderId = orderId;
//			this.menuId = menuId;
//			this.quantity = quantity;
//			this.totalPrice = totalPrice;
//		}
		
		OrderItemDAOImpl impl2 = new OrderItemDAOImpl();
		OrderItem item = new OrderItem(id, 1, 1, 2500);
		impl2.addOrderItem(item);
		
		
		
	}

}
