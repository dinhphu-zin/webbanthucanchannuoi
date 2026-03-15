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
import java.sql.Date;
import java.util.List;
import model.Voucher;

/**
 *
 * @author Admin
 */
@WebServlet(name = "AdminVoucherServlet", urlPatterns = {"/adminvoucher"})
public class AdminVoucherServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminVoucherServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminVoucherServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Voucher> list = Database.getVoucherDao().findAll();
        request.setAttribute("listVouchers", list);
        
        request.setAttribute("title", "QuanLyVC");
        request.getRequestDispatcher("./views/admin/qlvoucher.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Database.getVoucherDao().deleteVoucher(id); 
        } else if ("add".equals(action) || "update".equals(action)) {
            // Lấy dữ liệu từ form
            String code = request.getParameter("code");
            double discount = Double.parseDouble(request.getParameter("discount"));
            double minOrder = Double.parseDouble(request.getParameter("minOrder"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            Date start = Date.valueOf(request.getParameter("startDate")); // Format yyyy-MM-dd
            Date end = Date.valueOf(request.getParameter("endDate"));
            boolean status = request.getParameter("status") != null; // Checkbox checked = true

            Voucher v = new Voucher(quantity, code, discount, minOrder, quantity, start, end, status);
            v.setCode(code);
            v.setDiscountAmount(discount);
            v.setMinOrderValue(minOrder);
            v.setQuantity(quantity);
            v.setStartDate(start);
            v.setEndDate(end);
            v.setStatus(status);

            if ("add".equals(action)) {
                Database.getVoucherDao().insertVoucher(v);
            } else {
                int id = Integer.parseInt(request.getParameter("id"));
                v.setId(id);
                Database.getVoucherDao().updateVoucher(v);
            }
        }
        response.sendRedirect("adminvoucher");
    }
}
