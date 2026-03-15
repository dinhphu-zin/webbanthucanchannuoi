/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Cart;
import model.Cart_item;
import model.User;

/**
 *
 * @author GIGABYTE
 */
@WebServlet(name = "AddToCartServlet", urlPatterns = {"/AddToCartServlet"})
public class AddToCartServlet extends HttpServlet {

   @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("home");

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        try {
            int productId = Integer.parseInt(request.getParameter("id_product"));

            int quantity = 1;
            String quantityStr = request.getParameter("quantity");
            if (quantityStr != null && !quantityStr.isEmpty()) {
                quantity = Integer.parseInt(quantityStr);
            }

            Cart cart = Database.getCartDao().findCartByUserId(user.getId());
            int cartId;
            if (cart != null) {
                cartId = cart.getCart_id();
            } else {
                cartId = Database.getCartDao().insertCart(user.getId());
            }

            Cart_item cartItem = Database.getCart_itemDao().findItem(cartId, productId);

            if (cartItem != null) {
                int newQuantity = cartItem.getQuantity() + quantity;
                Database.getCart_itemDao().updateItem(cartId, productId, quantity);
            } else {
                Database.getCart_itemDao().insertCart_item(cartId, productId, quantity);
            }

            String action = request.getParameter("action");

            if ("buyNow".equals(action)) {
                response.sendRedirect("cart");
            } else {
                String referer = request.getHeader("Referer");
                if (referer != null) {
                    response.sendRedirect(referer);
                } else {
                    response.sendRedirect("home");
                }
            }

        } catch (NumberFormatException e) {
            System.out.println("Lỗi ép kiểu số: " + e.getMessage());
            response.sendRedirect("home");
        } catch (Exception e) {
            System.out.println("DEBUG LỖI EXCEPTION:");
            e.printStackTrace(); // In lỗi đầy đủ ra console
        }
    }
}
