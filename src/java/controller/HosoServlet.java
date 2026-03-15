/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.dao.UserDao;
import data.utils.API;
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
import model.User;

/**
 *
 * @author GIGABYTE
 */
@WebServlet(name = "HosoServlet", urlPatterns = {"/profile"})
public class HosoServlet extends HttpServlet {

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
            out.println("<title>Servlet ProfileServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ProfileServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> lisUser = Database.getUserDao().findAllUser();
        request.setAttribute("listUser", lisUser);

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

        request.setAttribute("profile", user);

        request.setAttribute("title", "My-Profile");
        request.getRequestDispatcher("./views/hoso.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        UserDao userDao = Database.getUserDao();

        if ("update".equals(action)) {
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");

            user.setName(name);
            user.setPhone(phone);
            user.setEmail(email);

            userDao.updateUser(user.getId(), name, email, phone);

            request.getSession().setAttribute("user", user);

            request.setAttribute("message", "Cập nhật thông tin thành công!");
            request.setAttribute("alertType", "success");

            request.setAttribute("profile", user);
            request.getRequestDispatcher("./views/hoso.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            userDao.deleteUser(user.getId());
            request.getSession().invalidate();
            response.sendRedirect("login?msg=AccountDeleted");
        } else if ("changePassword".equals(action)) {
            String currentPass = request.getParameter("currentPass");
            String newPass = request.getParameter("newPass");
            String confirmPass = request.getParameter("confirmPass");

            String currentPassHash = API.getMd5(currentPass);

            if (!currentPassHash.equals(user.getPassword())) {
                request.setAttribute("message", "Mật khẩu hiện tại không đúng!");
                request.setAttribute("alertType", "danger");
            } else if (!newPass.equals(confirmPass)) {
                request.setAttribute("message", "Mật khẩu xác nhận không khớp!");
                request.setAttribute("alertType", "danger");
            } else {
                String newPassHash = API.getMd5(newPass);

                userDao.changePassword(user.getId(), newPassHash);

                user.setPassword(newPassHash);
                request.getSession().setAttribute("user", user);

                request.setAttribute("message", "Đổi mật khẩu thành công!");
                request.setAttribute("alertType", "success");
            }

            request.setAttribute("profile", user);
            request.getRequestDispatcher("./views/hoso.jsp").forward(request, response);
        }
    }

}
