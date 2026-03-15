/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.PrintWriter;
import data.dao.Database;
import data.dao.OrderDao;
import data.dao.OrderItemDao;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Address;
import model.Order;
import model.OrderItem;
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/adminorder"})
public class AdminOrderServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminOrderServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminOrderServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        if ("view".equals(action) && idStr != null) {
            int orderId = Integer.parseInt(idStr);
            // 1. Lấy thông tin đơn hàng
            Order order = Database.getOrderDao().findById(orderId);
            // 2. Lấy danh sách sản phẩm
            List<OrderItem> listItems = Database.getOrderItemDao().findByOrderId(orderId);
            
            
            List<User> userList = Database.getUserDao().findByid(order.getUser_id());
            User user = null;
            if (userList != null && !userList.isEmpty()) {
                user = userList.get(0);
            }
            List<Address> addrList = Database.getAddressDao().findAllAddress();
            Address shipAddress = (addrList != null && !addrList.isEmpty()) ? addrList.get(0) : null;

            request.setAttribute("order", order);
            request.setAttribute("listItems", listItems);
            
            request.setAttribute("userOrder", user); // Đặt tên biến là userOrder để tránh trùng session user admin
            request.setAttribute("shipAddress", shipAddress);
            
            
            request.setAttribute("title", "Admin-ChiTietOrder");
            request.getRequestDispatcher("./views/admin/order-detailadmin.jsp").forward(request, response);
        } else {
            List<Order> listOrders = Database.getOrderDao().findAll();
            request.setAttribute("listOrders", listOrders);
            
            request.setAttribute("title", "Admin-Order");
            request.getRequestDispatcher("./views/admin/qloder.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        OrderDao orderDao = Database.getOrderDao();

        if ("approve".equals(action)) {
            orderDao.updateStatus(orderId, "Shipping");
        } else if ("cancel".equals(action)) {
            orderDao.updateStatus(orderId, "Cancelled");
        } else if ("complete".equals(action)) {
            orderDao.updateStatus(orderId, "Completed");
        }

        response.sendRedirect("adminorder");
    }

}
