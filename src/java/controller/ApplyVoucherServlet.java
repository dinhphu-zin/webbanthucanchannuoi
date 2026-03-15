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
import jakarta.servlet.http.HttpSession;
import java.util.Date;
import model.Voucher;

/**
 *
 * @author Admin
 */
@WebServlet(name = "ApplyVoucherServlet", urlPatterns = {"/ApplyVoucherServlet"})
public class ApplyVoucherServlet extends HttpServlet {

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
            out.println("<title>Servlet ApplyVoucherServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ApplyVoucherServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    // Xử lý nút "Hủy mã" (Nếu khách không muốn dùng nữa)

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("remove".equals(action)) {
            request.getSession().removeAttribute("appliedVoucher");
            request.getSession().setAttribute("voucherMessage", "Đã hủy mã giảm giá.");
            request.getSession().setAttribute("alertType", "info");
        }

        String redirectUrl = request.getParameter("redirectUrl");
        if (redirectUrl != null) {
            response.sendRedirect(redirectUrl);
        } else {
            response.sendRedirect("checkout");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String code = request.getParameter("voucherCode");
        String totalAmountStr = request.getParameter("currentTotal");
        String redirectUrl = request.getParameter("redirectUrl"); // Giữ lại link để quay về

        double currentTotal = 0;
        if (totalAmountStr != null && !totalAmountStr.isEmpty()) {
            currentTotal = Double.parseDouble(totalAmountStr);
        }
        Voucher v = Database.getVoucherDao().findByCode(code);

        String message = "";
        String alertType = "danger";

        if (v == null) {
            message = "Mã giảm giá không tồn tại!";
        } else {
            Date today = new Date(System.currentTimeMillis());

            if (!v.isStatus()) {
                message = "Mã này đang bị khóa!";
            } else if (v.getQuantity() <= 0) {
                message = "Mã này đã hết lượt sử dụng!";
            } else if (today.before(v.getStartDate())) {
                message = "Mã này chưa đến đợt áp dụng!";
            } else if (today.after(v.getEndDate())) {
                message = "Mã này đã hết hạn!";
            } else if (currentTotal < v.getMinOrderValue()) {
                message = "Đơn hàng chưa đủ giá trị tối thiểu (" + v.getMinOrderValue() + " đ) để dùng mã này!";
            } else {
                request.getSession().setAttribute("appliedVoucher", v);
                message = "Áp dụng mã " + v.getCode() + " thành công!";
                alertType = "success"; // Màu xanh
            }
        }

        // 4. Lưu thông báo và quay lại trang Checkout
        request.getSession().setAttribute("voucherMessage", message);
        request.getSession().setAttribute("alertType", alertType);

        // Quay lại trang checkout kèm theo các tham số cũ
        if (redirectUrl != null && !redirectUrl.isEmpty()) {
            response.sendRedirect(redirectUrl);
        } else {
            response.sendRedirect("checkout");
        }
    }

}
