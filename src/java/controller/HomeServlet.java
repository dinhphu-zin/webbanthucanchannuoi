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
import java.util.ArrayList;
import java.util.List;
import model.Cart;
import model.CartDetail;
import model.Cart_item;
import model.Category;
import model.Product;
import model.User;

/**
 *
 * @author GIGABYTE
 */
@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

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
            out.println("<title>Servlet HomeServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet HomeServlet at " + request.getContextPath() + "</h1>");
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

        List<Category> listCategory = Database.getCategoryDao().findAllCategory();
        request.setAttribute("listCategory", listCategory);
        List<Product> listProduct = Database.getProductDao().findAllProduct();
        request.setAttribute("listProduct", listProduct);

//        User user = Database.getUserDao().
        User user = (User) request.getSession().getAttribute("user");
        request.setAttribute("user", user);

        List<CartDetail> listItems = new ArrayList<>();

        if (user != null) {
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("admin");
                return;
            }

            Cart cart = Database.getCartDao().findCartByUserId(user.getId());

            if (cart != null) {
                listItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
            }
        }
        request.setAttribute("cartItems", listItems);

        String id_category = request.getParameter("id_category");
        request.setAttribute("id_category", id_category);
  

        addProductToCart(request);

        request.setAttribute("title", "Home Page");
        request.getRequestDispatcher("./views/home.jsp").include(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    void addProductToCart(HttpServletRequest request) {
        int id_product;
        try {
            id_product = Integer.parseInt(request.getParameter("id_product"));
        } catch (Exception e) {
            id_product = 0;
        }
        List<Product> cart = (List<Product>) request.getSession().getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }
        if (id_product > 0) {
            Product product = Database.getProductDao().findProduct(id_product);
            boolean isProductInCart = false;
            for (Product p : cart) {
                if (p.getProduct_id() == id_product) {
                    p.setQuantity(p.getQuantity() + 1);
                    isProductInCart = true;
                }
            }
            if (!isProductInCart) {
                cart.add(product);
            }
        }
        request.getSession().setAttribute("cart", cart);
    }

}
