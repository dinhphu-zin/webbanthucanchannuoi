/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.CategoryDao;
import data.dao.Database;
import data.dao.ProductDao;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Category;
import model.Product;

/**
 *
 * @author Admin
 */
@WebServlet(name = "QLProductServlet", urlPatterns = {"/adminproduct"})
public class AdminProductServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet QLProductServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet QLProductServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductDao productDao = Database.getProductDao();
        CategoryDao categoryDao = Database.getCategoryDao();

        String keyword = request.getParameter("keyword");
        List<Product> listProduct;

        if (keyword != null && !keyword.trim().isEmpty()) {

            listProduct = productDao.searchProducts(keyword, 0, 0, 0, null);
        } else {
            listProduct = productDao.findAllProduct();
        }

        List<Category> listCategory = categoryDao.findAllCategory();

        request.setAttribute("listProduct", listProduct);
        request.setAttribute("listCategory", listCategory);

        request.setAttribute("keyword", keyword);

        request.setAttribute("title", "Admin-Product");
        request.getRequestDispatcher("./views/admin/qlproduct.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Database.getProductDao().deleteProduct(id);
            } else if ("add".equals(action) || "update".equals(action)) {

                String name = request.getParameter("name");
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));
                double price = Double.parseDouble(request.getParameter("price"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                String image = request.getParameter("image");

                boolean status = request.getParameter("status") != null;

                if ("add".equals(action)) {
                    Database.getProductDao().insertProduct(categoryId, name, image, quantity, price, status);
                } else if ("update".equals(action)) {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Database.getProductDao().updateProduct(id, categoryId, name, image, quantity, price, status);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("adminproduct");
    }

}
