/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Cart;
import model.CartDetail;
import model.Product;
import model.User;

/**
 *
 * @author GIGABYTE
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        Cart cart = Database.getCartDao().findCartByUserId(user.getId());

        if (cart != null) {
            List<CartDetail> listItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
            request.setAttribute("cartItems", listItems);

            // Tính tổng tiền
            double grandTotal = 0;
            for (CartDetail item : listItems) {
                grandTotal += item.getTotalPrice();
            }

            request.setAttribute("grandTotal", grandTotal);
        } else {
            System.out.println("Debug: User này chưa có Cart trong DB!");
        }

        request.setAttribute("title", "Cart Detail");
        request.getRequestDispatcher("./views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        updateDelete(request, response);
    }

    void updateDelete(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        User user = (User) request.getSession().getAttribute("user");

        if (user != null) {
            String action = request.getParameter("action");
            int productId = Integer.parseInt(request.getParameter("id_product"));
            Cart cart = Database.getCartDao().findCartByUserId(user.getId());

            if (cart != null) {
                int cartId = cart.getCart_id();

                switch (action) {
                    case "update":
                        int quantity = Integer.parseInt(request.getParameter("quantity"));
                        if (quantity > 0) {
                            Database.getCart_itemDao().updateItem(cartId, productId, quantity);
                        }
                        break;
                    case "delete":
                        Database.getCart_itemDao().deleteCart_item(cartId, productId);
                        break;
                }
            }
        }
        // Load lại trang cart (Gọi lại doGet)
        response.sendRedirect("cart");
    }
}
