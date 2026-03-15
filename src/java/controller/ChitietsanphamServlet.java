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

@WebServlet(name = "ChitietsanphamServlet", urlPatterns = {"/chitietsanpham"})
public class ChitietsanphamServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ChiTietSanPhamServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ChiTietSanPhamServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idP = Integer.parseInt(request.getParameter("id_product"));
        int idC = Integer.parseInt(request.getParameter("id_category"));

        Product pro = Database.getProductDao().findProduct(idP);
        Category cate = Database.getCategoryDao().findCategory(idC);

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        List<CartDetail> listItems = new ArrayList<>();
        Cart cart = Database.getCartDao().findCartByUserId(user.getId());
        if (cart != null) {
            listItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
        }
        request.setAttribute("cartItems", listItems);

        List<CartDetail> allItems = new ArrayList<>();

        if (cart != null) {
            allItems = Database.getCart_itemDao().findCartItemsByCartId(cart.getCart_id());
        }
        request.setAttribute("cart_items", allItems);

        if (pro != null) {
            request.setAttribute("pro", pro);
            request.setAttribute("cate", cate);
        }

        List<Product> lisProduct = Database.getProductDao().findAllProduct();
        request.setAttribute("lisProduct", lisProduct);

        List<Category> lisCategory = Database.getCategoryDao().findAllCategory();
        request.setAttribute("lisCategory", lisCategory);

        // 3. Đẩy dữ liệu sang JSP
        request.setAttribute("title", "Chi tiết sản phẩm");
        request.getRequestDispatcher("./views/chitietsanpham.jsp").include(request, response);
    }

    private void updateQuantity(HttpServletRequest request) {
        String action = request.getParameter("action");
        int id_product;

        try {
            id_product = Integer.parseInt(request.getParameter("id_product"));
        } catch (Exception e) {
            return;
        }

        if (action == null) {
            return;
        }

        List<Product> cart = (List<Product>) request.getSession().getAttribute("cart");
        if (cart == null) {
            return;
        }

        for (Product p : cart) {
            if (p.getProduct_id() == id_product) {

                if (action.equals("increase")) {
                    p.setQuantity(p.getQuantity() + 1);
                }

                if (action.equals("decrease")) {
                    if (p.getQuantity() > 1) {
                        p.setQuantity(p.getQuantity() - 1);
                    }
                }
            }
        }

        request.getSession().setAttribute("cart", cart);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
