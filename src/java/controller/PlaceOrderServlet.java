/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Cart_itemDao;
import data.dao.Database;
import data.dao.OrderDao;
import data.dao.OrderItemDao;
import data.dao.ProductDao;
import data.dao.VoucherDao;
import data.impl.Cart_itemImpl;
import java.io.IOException;
import java.util.List;
import java.sql.Timestamp;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.PrintWriter;
import model.Cart;
import model.CartDetail;
import model.Order;
import model.OrderItem;
import model.User;
import model.Voucher;


/**
 *
 * @author Admin
 */
@WebServlet(name = "PlaceOrderServlet", urlPatterns = {"/PlaceOrderServlet"})
public class PlaceOrderServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet PlaceOrderServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet PlaceOrderServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

  
        User user = (User)  request.getSession().getAttribute("user");

        if (user != null) {
            try {
                
                int addressId = Integer.parseInt(request.getParameter("addressId"));
                String paymentMethod = request.getParameter("paymentMethod"); 
                double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
                String selectedProductIds = request.getParameter("selectedProductIds");

                Voucher voucher = (Voucher) request.getSession().getAttribute("appliedVoucher");
                double finalTotal = totalAmount + 30000; 
                if (voucher != null) {
                    finalTotal -= voucher.getDiscountAmount();
                }
                if (finalTotal < 0) {
                    finalTotal = 0;
                }

                Order order = new Order();
                order.setUser_id(user.getId());
                order.setAddress_id(addressId);
                order.setTotal_amount(finalTotal);
                order.setStatus("Pending"); 
                order.setCreated_at(new Timestamp(System.currentTimeMillis()));

                int orderId = Database.getOrderDao().createOrder(order); 

                if (orderId > 0) {
                    Cart_itemDao cartItemDao = Database.getCart_itemDao();
                    ProductDao productDao = Database.getProductDao();
                    OrderItemDao orderItemDao = Database.getOrderItemDao();

                    Cart cart = Database.getCartDao().findCartByUserId(user.getId());
                    
                    List<CartDetail> allItems = ((Cart_itemImpl) cartItemDao).findCartItemsByCartId(cart.getCart_id());

                    // Lọc ra các sản phẩm được chọn mua
                    String[] idsArray = selectedProductIds.split(",");

                    for (CartDetail item : allItems) {
                        for (String idStr : idsArray) {
                            if (Integer.parseInt(idStr.trim()) == item.getProductId()) {

                                OrderItem orderItem = new OrderItem();
                                orderItem.setOrder_id(orderId);
                                orderItem.setProduct_id(item.getProductId());
                                orderItem.setPrice(item.getPrice());
                                orderItem.setQuantity(item.getQuantity());
                                orderItemDao.insertOrderItem(orderItem);

                                productDao.decreaseStock(item.getProductId(), item.getQuantity());

                                ((Cart_itemImpl) cartItemDao).deleteCart_item(cart.getCart_id(), item.getProductId());
                            }
                        }
                    }

                    if (voucher != null) {
                        VoucherDao voucherDao = Database.getVoucherDao();
                        voucherDao.decreaseQuantity(voucher.getCode());
                        request.getSession().removeAttribute("appliedVoucher"); 
                    }

                    // 6. THÀNH CÔNG -> CHUYỂN ĐẾN TRANG THÔNG BÁO HOẶC LỊCH SỬ ĐƠN
                    // response.sendRedirect("order-success.jsp?id=" + orderId);
                    // Hoặc chuyển về trang danh sách đơn hàng của user
                    response.sendRedirect("my-orders");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("checkout?error=SystemError");
            }
        } else {
            response.sendRedirect("login");
        }
    }
}
