/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.impl.AddressImpl;
import data.impl.CartImpl;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import model.Address;
import model.Cart;
import model.CartDetail;
import model.User;
import model.Voucher;


/**
 *
 * @author Admin
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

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
            out.println("<title>Servlet CheckoutServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CheckoutServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        String selectedIds = request.getParameter("selectedProductIds");
        request.setAttribute("selectedProductIds", selectedIds);

        Cart cart = Database.getCartDao().findCartByUserId(user.getId());

        List<CartDetail> allItems = new ArrayList<>();

        if (cart != null) {
            allItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
        }
        request.setAttribute("cartItems", allItems);

        if (cart != null && selectedIds != null && !selectedIds.isEmpty()) {
            List<CartDetail> checkoutItems = new ArrayList<>();
            double totalAmount = 0;

            String[] idsArray = selectedIds.split(",");

            for (CartDetail item : allItems) {
                for (String idStr : idsArray) {
                    try {
                        if (Integer.parseInt(idStr.trim()) == item.getProductId()) {
                            checkoutItems.add(item);
                            totalAmount += item.getTotalPrice();
                            break;
                        }
                    } catch (NumberFormatException e) {
                        continue;
                    }
                }
            }

            request.setAttribute("checkoutItems", checkoutItems);
            request.setAttribute("totalAmount", totalAmount);
        }

        List<Address> addressList = Database.getAddressDao().findAddressByUser(user.getId());
        request.setAttribute("listAddresses", addressList);
        
        List<Voucher> listVouchers = Database.getVoucherDao().findAll();
        request.setAttribute("listVouchers", listVouchers);



        Address defaultAddress = null;
        String selectedAddrId = request.getParameter("selectedAddressId");

        if (selectedAddrId != null && !selectedAddrId.isEmpty()) {
            int id = Integer.parseInt(selectedAddrId);
            for (Address a : addressList) {
                if (a.getAddress_id() == id) {
                    defaultAddress = a;
                    break;
                }
            }
        }

        if (defaultAddress == null && addressList != null && !addressList.isEmpty()) {
            defaultAddress = addressList.get(0);
        }

        request.setAttribute("address", defaultAddress);
        request.setAttribute("title", "Checkout");

        request.getRequestDispatcher("./views/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user != null) {
            request.setCharacterEncoding("UTF-8");

            String name = request.getParameter("receiverName");
            String phone = request.getParameter("phone");
            String fullAddr = request.getParameter("fullAddress");
            String selectedProductIds = request.getParameter("selectedProductIds");

            AddressImpl dao = new AddressImpl();

            dao.insertAddress(0,user.getId(), fullAddr, phone, name);

            response.sendRedirect("checkout?selectedProductIds=" + selectedProductIds);
        } else {
            response.sendRedirect("login");
        }
    }
}
