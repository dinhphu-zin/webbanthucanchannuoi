/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author Admin
 */
@WebServlet(name = "ChatBotServlet", urlPatterns = {"/ChatBotServlet"})
public class ChatBotServlet extends HttpServlet {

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
            out.println("<title>Servlet ChatBotServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ChatBotServlet at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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

        response.setContentType("text/plain; charset=UTF-8");

        String userMessage = request.getParameter("message");

        System.out.println("User sent: " + userMessage);

        String botReply = getBotResponse(userMessage);

        System.out.println("Bot replying: " + botReply);

        PrintWriter out = response.getWriter();
        out.print(botReply);
        out.flush();
        out.close();
    }

    private String getBotResponse(String message) {
    if (message == null || message.trim().isEmpty()) {
        return "Bạn chưa nhập nội dung nè 😊 Bạn cần tư vấn thức ăn cho vật nuôi nào ạ?";
    }

    String msg = message.toLowerCase().trim();

    // Chào hỏi
    if (msg.contains("hi") || msg.contains("hello") || msg.contains("chào") || msg.contains("alo") || msg.contains("xin chào")) {
        return "Chào bạn! 👋 Mình là trợ lý tư vấn thức ăn chăn nuôi. Mình có thể giúp bạn chọn cám cho heo, gà, vịt, bò, cá…";
    }

    // Giới thiệu
    if (msg.contains("bạn là ai") || msg.contains("tên gì") || msg.contains("ai vậy")) {
        return "Mình là chatbot tư vấn của cửa hàng Thức Ăn Chăn Nuôi 🌾🐷🐔, luôn sẵn sàng hỗ trợ bạn 24/7.";
    }

    // Khen – chê
    if (msg.contains("ngu") || msg.contains("dở")) {
        return "Mình xin lỗi nếu trả lời chưa đúng 😥 Bạn nói rõ thêm để mình tư vấn chính xác hơn nhé!";
    }
    if (msg.contains("giỏi") || msg.contains("tốt")) {
        return "Cảm ơn bạn nhiều ạ ❤️ Mình sẽ cố gắng hỗ trợ bạn tốt nhất!";
    }

    // Sản phẩm – vật nuôi
    if (msg.contains("heo") || msg.contains("lợn")) {
        return "Bên mình có thức ăn cho heo con, heo thịt, heo nái mang thai và sau sinh. Bạn nuôi heo ở giai đoạn nào ạ?";
    }
    if (msg.contains("gà")) {
        return "Bên mình có cám cho gà con, gà thịt, gà đẻ trứng. Bạn nuôi gà thịt hay gà trứng ạ?";
    }
    if (msg.contains("vịt") || msg.contains("ngan")) {
        return "Cửa hàng có thức ăn cho vịt thịt, vịt đẻ, ngan. Bạn cho mình biết độ tuổi đàn vịt nhé.";
    }
    if (msg.contains("bò") || msg.contains("trâu")) {
        return "Bên mình có cám tăng trọng, cám vỗ béo và thức ăn bổ sung khoáng cho bò, trâu.";
    }
    if (msg.contains("cá")) {
        return "Shop có thức ăn cho cá tra, cá rô phi, cá koi, cá cảnh với nhiều kích cỡ viên khác nhau.";
    }

    // Chất lượng
    if (msg.contains("chính hãng") || msg.contains("chất lượng") || msg.contains("tốt không")) {
        return "Sản phẩm bên mình đều là hàng chính hãng từ các nhà máy uy tín, đảm bảo dinh dưỡng và an toàn cho vật nuôi.";
    }

    // Giá cả
    if (msg.contains("giá") || msg.contains("bao nhiêu tiền") || msg.contains("mắc") || msg.contains("rẻ")) {
        return "Giá thức ăn phụ thuộc vào loại và hãng. Bạn cho mình biết nuôi con gì để mình báo giá chính xác nhé.";
    }

    // Khuyến mãi
    if (msg.contains("giảm giá") || msg.contains("khuyến mãi") || msg.contains("voucher")) {
        return "Cửa hàng thường có ưu đãi cho khách mua số lượng lớn hoặc khách quen. Bạn liên hệ trực tiếp để được giá tốt nhất nhé!";
    }

    // Giao hàng
    if (msg.contains("ship") || msg.contains("giao hàng") || msg.contains("vận chuyển")) {
        return "Bên mình có hỗ trợ giao hàng tận nơi 🚚. Khu vực gần giao trong ngày, xa hơn từ 1–2 ngày.";
    }

    // Thanh toán
    if (msg.contains("thanh toán") || msg.contains("cod") || msg.contains("chuyển khoản")) {
        return "Bên mình hỗ trợ thanh toán COD (nhận hàng trả tiền) và chuyển khoản ngân hàng.";
    }

    // Đổi trả
    if (msg.contains("hỏng") || msg.contains("ẩm") || msg.contains("đổi trả")) {
        return "Nếu sản phẩm bị lỗi do nhà sản xuất hoặc vận chuyển, shop hỗ trợ đổi trả nhanh chóng cho bạn ạ.";
    }

    // Địa chỉ
    if (msg.contains("địa chỉ") || msg.contains("ở đâu") || msg.contains("đến mua")) {
        return "Cửa hàng ở: 123 Đường ABC, Huyện XYZ. Mở cửa từ 7h sáng đến 6h chiều mỗi ngày.";
    }

    // Cảm ơn – tạm biệt
    if (msg.contains("cảm ơn") || msg.contains("thanks")) {
        return "Dạ cảm ơn bạn đã liên hệ 🌾 Chúc bạn chăn nuôi hiệu quả!";
    }
    if (msg.contains("bye") || msg.contains("tạm biệt")) {
        return "Chào bạn nhé 👋 Khi cần thức ăn chăn nuôi cứ quay lại hỏi mình!";
    }

    // Mặc định
    return "Mình chưa hiểu rõ câu hỏi 🤔 Bạn cho mình biết đang nuôi con gì và số lượng bao nhiêu để mình tư vấn chính xác hơn nhé!";
}
}