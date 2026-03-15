/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.dao.OrderDao;
import data.dao.OrderItemDao;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import model.Cart;
import model.CartDetail;
import model.Order;
import model.OrderItem;
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "OrderServlet", urlPatterns = {"/my-orders"})
public class OrderServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UserOrderServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UserOrderServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        Cart cart = Database.getCartDao().findCartByUserId(user.getId());

        List<CartDetail> allItems = new ArrayList<>();

        if (cart != null) {
            allItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
        }
        request.setAttribute("cartItems", allItems);
        
        OrderDao orderDao = Database.getOrderDao();
        OrderItemDao itemDao = Database.getOrderItemDao();

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                int orderId = Integer.parseInt(idStr);
                Order order = orderDao.findById(orderId);

                if (order != null && order.getUser_id() == user.getId()) {
                    List<OrderItem> listItems = itemDao.findByOrderId(orderId);
                    request.setAttribute("order", order);
                    request.setAttribute("listItems", listItems);
                    request.getRequestDispatcher("./views/order_detail.jsp").forward(request, response);
                    return;
                }
            }
        }
        if ("cancel".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("id"));
            Order order = orderDao.findById(orderId);

            if (order != null && order.getUser_id() == user.getId() && "Pending".equals(order.getStatus())) {
                orderDao.updateStatus(orderId, "Cancelled");

                List<OrderItem> items = itemDao.findByOrderId(orderId);
                data.impl.ProductImpl productDao = (data.impl.ProductImpl) Database.getProductDao();

                for (OrderItem item : items) {

                    productDao.restoreStock(item.getProduct_id(), item.getQuantity());
                }
            }
            response.sendRedirect("my-orders");
            return;
        }

        List<Order> listOrders = orderDao.findByUserId(user.getId());
        request.setAttribute("listOrders", listOrders);
        request.setAttribute("title", "Đơn Hàng");
        request.getRequestDispatcher("./views/order.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

}
