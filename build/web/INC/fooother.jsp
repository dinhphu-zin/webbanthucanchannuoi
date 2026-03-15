<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>





<button class="btn btn-primary rounded-circle shadow-lg" 
        style="position: fixed; bottom: 30px; right: 30px; width: 60px; height: 60px; z-index: 9999999; border: none;" 
        onclick="toggleChat()">
    <i class="fa fa-comments fa-2x text-white">💬</i>
</button>

<div id="chatBox" class="card shadow-lg" 
     style="display: none; position: fixed; bottom: 100px; right: 30px; width: 320px; height: 450px; z-index: 999999; border-radius: 15px; overflow: hidden;">

    <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
        <h6 class="mb-0 fw-bold"><i class="fa fa-robot me-2"></i>Trợ lý ảo</h6>
        <button type="button" class="btn-close btn-close-white" onclick="toggleChat()"></button>
    </div>

    <div class="card-body bg-light overflow-auto" id="chatContent" style="height: 330px; scroll-behavior: smooth;">
        <div class="d-flex flex-row justify-content-start mb-3">
            <img src="https://cdn-icons-png.flaticon.com/512/4712/4712035.png" alt="bot" style="width: 35px; height: 35px; border-radius: 50%;">
            <div class="p-2 ms-2 bg-white border rounded shadow-sm text-dark" style="max-width: 80%;">
                Chào bạn! Mình có thể giúp gì cho bạn?
            </div>
        </div>
    </div>

    <div class="card-footer bg-white border-top p-2">
        <div class="input-group">
            <input type="text" id="userMsg" name="message" class="form-control border-0" placeholder="Nhập tin nhắn..." onkeypress="handleEnter(event)">
            <button class="btn btn-primary rounded-circle ms-2" style="width: 40px; height: 40px;" onclick="sendMessage()">
                <i class="fa fa-paper-plane"></i>
            </button>
        </div>
    </div>
</div>



<!-- Footer -->
<footer class="text-center text-lg-start text-white" style="background-color: #1c2331">
  <!-- Section: Social media -->
  <section class="d-flex justify-content-between p-4" style="background-color: #4caf50">
    <!-- Left -->
    <div class="me-5">
      <span>Kết nối với chúng tôi qua mạng xã hội:</span>
    </div>
    <!-- Left -->

    <!-- Right -->
    <div>
      <a href="#" class="text-white me-4">
        <i class="fab fa-facebook-f"></i>
      </a>
      <a href="#" class="text-white me-4">
        <i class="fab fa-youtube"></i>
      </a>
      <a href="#" class="text-white me-4">
        <i class="fab fa-instagram"></i>
      </a>
      <a href="#" class="text-white me-4">
        <i class="fab fa-tiktok"></i>
      </a>
    </div>
    <!-- Right -->
  </section>
  <!-- Section: Social media -->

  <!-- Section: Links -->
  <section class="">
    <div class="container text-center text-md-start mt-5">
      <!-- Grid row -->
      <div class="row mt-3">

        <!-- Company -->
        <div class="col-md-3 col-lg-4 col-xl-3 mx-auto mb-4">
          <h6 class="text-uppercase fw-bold">Cửa hàng thức ăn chăn nuôi</h6>
          <hr class="mb-4 mt-0 d-inline-block mx-auto"
              style="width: 60px; background-color: #7c4dff; height: 2px" />
          <p>
            Chuyên cung cấp thức ăn cho: <br>
            – Heo – Gà – Vịt – Bò – Dê – Cá<br>
            Uy tín – Chất lượng – Giá tốt tại địa phương.
          </p>
        </div>

        <!-- Products -->
        <div class="col-md-2 col-lg-2 col-xl-2 mx-auto mb-4">
          <h6 class="text-uppercase fw-bold">Sản phẩm</h6>
          <hr class="mb-4 mt-0 d-inline-block mx-auto"
              style="width: 60px; background-color: #7c4dff; height: 2px" />
          <p><a href="#" class="text-white">Thức ăn gia cầm</a></p>
          <p><a href="#" class="text-white">Thức ăn cho chó</a></p>
          <p><a href="#" class="text-white">Thức ăn thủy sản</a></p>
          <p><a href="#" class="text-white">Thức ăn cho mèo</a></p>
        </div>

        <!-- Useful Links -->
        <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
          <h6 class="text-uppercase fw-bold">Liên kết hữu ích</h6>
          <hr class="mb-4 mt-0 d-inline-block mx-auto"
              style="width: 60px; background-color: #7c4dff; height: 2px" />
          <p><a href="#" class="text-white">Tài khoản của bạn</a></p>
          <p><a href="#" class="text-white">Khuyến mãi</a></p>
          <p><a href="#" class="text-white">Hỗ trợ kỹ thuật</a></p>
          <p><a href="#" class="text-white">Chính sách giao hàng</a></p>
        </div>

        <!-- Contact -->
        <div class="col-md-4 col-lg-3 col-xl-3 mx-auto mb-md-0 mb-4">
          <h6 class="text-uppercase fw-bold">Liên hệ</h6>
          <hr class="mb-4 mt-0 d-inline-block mx-auto"
              style="width: 60px; background-color: #7c4dff; height: 2px" />
          <p><i class="fas fa-home mr-3"></i> Thôn phú, Xã đình phú, Huyện truong đình phú</p>
          <p><i class="fas fa-envelope mr-3"></i> channuoi.shop@gmail.com</p>
          <p><i class="fas fa-phone mr-3"></i> 0987654321</p>
          <p><i class="fas fa-truck mr-3"></i> Giao hàng tận nơi</p>
        </div>

      </div>
    </div>
  </section>
  <!-- Section: Links -->
      <script src="/Assets/js/main.js"></script>


  <!-- Copyright -->
  <div class="text-center p-3" style="background-color: rgba(0,0,0,0.2)">
    © 2025 Bản quyền thuộc về cửa hàng thức ăn chăn nuôi
  </div>
</footer>
<!-- Footer -->
<a href="#" class="btn btn-lg back-to-top rounded-circle"><i class="fa fa-arrow-up"></i></a>

<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="Assets/lib/wow/wow.min.js"></script>
<script src="Assets/lib/owlcarousel/owl.carousel.min.js"></script>
<script src="Assets/js/main.js"></script>

<script>
                // --- 1. Script xử lý nút Back to Top (Yêu cầu jQuery phải load trước) ---
                $(document).ready(function () { // Đảm bảo trang load xong mới chạy
                    $(window).scroll(function () {
                        if ($(this).scrollTop() > 300) {
                            $('.back-to-top').fadeIn('slow');
                        } else {
                            $('.back-to-top').fadeOut('slow');
                        }
                    });
                    $('.back-to-top').click(function (e) {
                        e.preventDefault();
                        $('html, body').animate({scrollTop: 0}, 100, 'swing');
                    });
                });
                // --- 2. Các hàm Chat Bot ---


                // 1. Hàm bật tắt khung chat
                function toggleChat() {
                    var chatBox = document.getElementById("chatBox");
                    chatBox.style.display = (chatBox.style.display === "none") ? "block" : "none";
                }

                // 2. Hàm xử lý phím Enter
                function handleEnter(e) {
                    if (e.key === "Enter")
                        sendMessage();
                }

                // 3. Hàm gửi tin nhắn
                function sendMessage() {
                    var input = document.getElementById("userMsg");
                    var message = input.value.trim();
                    if (message === "")
                        return;

                    // Hiện tin nhắn người dùng ngay lập tức
                    addMessageToChat(message, 'user');
                    input.value = "";

                    // Gửi AJAX
                    var xhr = new XMLHttpRequest();
                    // Đảm bảo đường dẫn tuyệt đối để không lỗi 404
                    xhr.open("POST", "${pageContext.request.contextPath}/ChatBotServlet", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");

                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                            if (xhr.status === 200) {
                                var reply = xhr.responseText;
                                console.log("Bot trả lời: " + reply); // Kiểm tra trong F12

                                // Nếu server trả về rỗng, tự gán câu mặc định
                                if (!reply || reply.trim() === "")
                                    reply = "Server đang im lặng...";

                                // Delay 0.5s cho giống người thật
                                setTimeout(function () {
                                    addMessageToChat(reply, 'bot');
                                }, 500);
                            }
                        }
                    };
                    xhr.send("message=" + encodeURIComponent(message));
                }

                // 4. Hàm vẽ tin nhắn (CẬP NHẬT: Dùng DOM an toàn để chắc chắn hiện chữ)
                function addMessageToChat(text, sender) {
                    var chatContent = document.getElementById("chatContent");

                    // Tạo thẻ bao ngoài
                    var rowDiv = document.createElement("div");
                    rowDiv.className = (sender === 'user') ? "d-flex justify-content-end mb-3" : "d-flex justify-content-start mb-3";

                    // Tạo bong bóng chat
                    var bubbleDiv = document.createElement("div");

                    if (sender === 'user') {
                        // Style User: Xanh, chữ Trắng
                        bubbleDiv.className = "p-2 me-2 bg-primary text-white rounded shadow-sm";
                    } else {
                        // Style Bot: Trắng, chữ Đen (Thêm border để dễ nhìn)
                        bubbleDiv.className = "p-2 ms-2 bg-white border rounded shadow-sm text-dark";
                    }

                    // Cấu hình chung cho bong bóng
                    bubbleDiv.style.maxWidth = "80%";
                    bubbleDiv.style.wordWrap = "break-word";

                    // QUAN TRỌNG: Dùng innerText để tránh lỗi HTML
                    bubbleDiv.innerText = text;

                    // Nếu là Bot thì thêm cái ảnh đại diện cho đẹp
                    if (sender === 'bot') {
                        var img = document.createElement("img");
                        img.src = "https://cdn-icons-png.flaticon.com/512/4712/4712035.png";
                        img.style.width = "35px";
                        img.style.height = "35px";
                        img.style.borderRadius = "50%";
                        rowDiv.appendChild(img);
                    }

                    rowDiv.appendChild(bubbleDiv);
                    chatContent.appendChild(rowDiv);

                    // Tự cuộn xuống dưới cùng
                    chatContent.scrollTop = chatContent.scrollHeight;
                }

</script>

</body>
</html><a href="#" class="btn btn-lg back-to-top rounded-circle"><i class="fa fa-arrow-up"></i></a>

<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="Assets/lib/wow/wow.min.js"></script>
<script src="Assets/lib/owlcarousel/owl.carousel.min.js"></script>
<script src="Assets/js/main.js"></script>

<script>
                // --- 1. Script xử lý nút Back to Top (Yêu cầu jQuery phải load trước) ---
                $(document).ready(function () { // Đảm bảo trang load xong mới chạy
                    $(window).scroll(function () {
                        if ($(this).scrollTop() > 300) {
                            $('.back-to-top').fadeIn('slow');
                        } else {
                            $('.back-to-top').fadeOut('slow');
                        }
                    });
                    $('.back-to-top').click(function (e) {
                        e.preventDefault();
                        $('html, body').animate({scrollTop: 0}, 100, 'swing');
                    });
                });
                // --- 2. Các hàm Chat Bot ---


                // 1. Hàm bật tắt khung chat
                function toggleChat() {
                    var chatBox = document.getElementById("chatBox");
                    chatBox.style.display = (chatBox.style.display === "none") ? "block" : "none";
                }

                // 2. Hàm xử lý phím Enter
                function handleEnter(e) {
                    if (e.key === "Enter")
                        sendMessage();
                }

                // 3. Hàm gửi tin nhắn
                function sendMessage() {
                    var input = document.getElementById("userMsg");
                    var message = input.value.trim();
                    if (message === "")
                        return;

                    // Hiện tin nhắn người dùng ngay lập tức
                    addMessageToChat(message, 'user');
                    input.value = "";

                    // Gửi AJAX
                    var xhr = new XMLHttpRequest();
                    // Đảm bảo đường dẫn tuyệt đối để không lỗi 404
                    xhr.open("POST", "${pageContext.request.contextPath}/ChatBotServlet", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");

                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                            if (xhr.status === 200) {
                                var reply = xhr.responseText;
                                console.log("Bot trả lời: " + reply); // Kiểm tra trong F12

                                // Nếu server trả về rỗng, tự gán câu mặc định
                                if (!reply || reply.trim() === "")
                                    reply = "Server đang im lặng...";

                                // Delay 0.5s cho giống người thật
                                setTimeout(function () {
                                    addMessageToChat(reply, 'bot');
                                }, 500);
                            }
                        }
                    };
                    xhr.send("message=" + encodeURIComponent(message));
                }

                // 4. Hàm vẽ tin nhắn (CẬP NHẬT: Dùng DOM an toàn để chắc chắn hiện chữ)
                function addMessageToChat(text, sender) {
                    var chatContent = document.getElementById("chatContent");

                    // Tạo thẻ bao ngoài
                    var rowDiv = document.createElement("div");
                    rowDiv.className = (sender === 'user') ? "d-flex justify-content-end mb-3" : "d-flex justify-content-start mb-3";

                    // Tạo bong bóng chat
                    var bubbleDiv = document.createElement("div");

                    if (sender === 'user') {
                        // Style User: Xanh, chữ Trắng
                        bubbleDiv.className = "p-2 me-2 bg-primary text-white rounded shadow-sm";
                    } else {
                        // Style Bot: Trắng, chữ Đen (Thêm border để dễ nhìn)
                        bubbleDiv.className = "p-2 ms-2 bg-white border rounded shadow-sm text-dark";
                    }

                    // Cấu hình chung cho bong bóng
                    bubbleDiv.style.maxWidth = "80%";
                    bubbleDiv.style.wordWrap = "break-word";

                    // QUAN TRỌNG: Dùng innerText để tránh lỗi HTML
                    bubbleDiv.innerText = text;

                    // Nếu là Bot thì thêm cái ảnh đại diện cho đẹp
                    if (sender === 'bot') {
                        var img = document.createElement("img");
                        img.src = "https://cdn-icons-png.flaticon.com/512/4712/4712035.png";
                        img.style.width = "35px";
                        img.style.height = "35px";
                        img.style.borderRadius = "50%";
                        rowDiv.appendChild(img);
                    }

                    rowDiv.appendChild(bubbleDiv);
                    chatContent.appendChild(rowDiv);

                    // Tự cuộn xuống dưới cùng
                    chatContent.scrollTop = chatContent.scrollHeight;
                }

</script>

</body>
</html>
