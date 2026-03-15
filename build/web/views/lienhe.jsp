<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Liên hệ | Thức ăn chăn nuôi</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f7fa;
        }
        .contact-box {
            max-width: 700px;
            margin: 60px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="contact-box">

        <h3 class="text-center text-success mb-4">
            📞 LIÊN HỆ – THỨC ĂN CHĂN NUÔI
        </h3>

        <!-- ✅ THÔNG BÁO GỬI THÀNH CÔNG -->
        <%
            if (request.getParameter("submit") != null) {
        %>
            <div class="alert alert-success text-center">
                ✅ Gửi liên hệ thành công! Chúng tôi sẽ phản hồi sớm nhất.
            </div>
        <%
            }
        %>

        <!-- FORM LIÊN HỆ -->
        <form method="post" action="lienhe.jsp">
            <div class="mb-3">
                <label class="form-label">Họ và tên</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Số điện thoại</label>
                <input type="text" name="phone" class="form-control">
            </div>

            <div class="mb-3">
                <label class="form-label">Nội dung liên hệ</label>
                <textarea name="message" class="form-control" rows="4" required></textarea>
            </div>

            <div class="d-flex justify-content-between">
                <button type="submit" name="submit" class="btn btn-success px-4">
                    Gửi liên hệ
                </button>

                <button type="button" class="btn btn-outline-secondary"
                        onclick="history.back()">
                    ← Quay lại
                </button>
            </div>
        </form>

    </div>
</div>

</body>
</html>
