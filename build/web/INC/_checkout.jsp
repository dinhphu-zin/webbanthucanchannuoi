<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    .grayscale {
        filter: grayscale(100%);
        pointer-events: none; /* Không cho click */
        cursor: not-allowed;
    }
    .checkout-summary {
        background: #f8f9fa;
        padding: 20px;
        border-radius: 10px;
        position: sticky;
        top: 20px;
    }
    .address-card {
        border: 2px dashed #0d6efd;
        background-color: #f8faff;
    }
    /* Style riêng cho các icon thanh toán */
    .payment-icon {
        border: 1px solid #eee;
        border-radius: 4px;
        padding: 2px;
        background: #fff;
    }
</style>

<div class="container py-5">
    <h2 class="mb-4 text-uppercase fw-bold">Xác nhận đơn hàng</h2>

    <div class="row g-5">

        <div class="col-md-7 col-lg-8">

            <h4 class="mb-3">Địa chỉ nhận hàng</h4>

            <c:if test="${empty address}">
                <div class="card p-4 shadow-sm mb-4 border-warning">
                    <h6 class="text-danger mb-3"><i class="fa fa-exclamation-circle"></i> Bạn chưa có địa chỉ nhận hàng.</h6>

                    <form action="checkout" method="POST">
                        <input type="hidden" name="selectedProductIds" value="${param.selectedProductIds}">
                        <div class="row g-3">
                            <div class="col-sm-6">
                                <label class="form-label">Tên người nhận</label>
                                <input type="text" class="form-control" name="receiverName" required placeholder="Ví dụ: Nguyễn Văn A">
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label">Số điện thoại</label>
                                <input type="text" class="form-control" name="phone" required placeholder="09xxxxxxxxx">
                            </div>
                            <div class="col-12">
                                <label class="form-label">Địa chỉ chi tiết</label>
                                <input type="text" class="form-control" name="fullAddress" required placeholder="Số nhà, Đường, Phường/Xã...">
                            </div>
                        </div>
                        <button class="btn btn-primary mt-3 w-100" type="submit">Lưu địa chỉ & Tiếp tục</button>
                    </form>
                </div>
            </c:if>

            <c:if test="${not empty address}">
                <div class="card address-card p-3 mb-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h5 class="fw-bold text-primary mb-1">${address.address} <span class="text-dark small fw-normal">| ${address.phone}</span></h5>
                            <p class="mb-0 text-secondary"><i class="fa fa-map-marker-alt me-2"></i>${address.full_name}</p>
                        </div>
                        <button type="button" class="btn btn-sm btn-outline-primary fw-bold" data-bs-toggle="modal" data-bs-target="#addressModal">
                            Thay đổi
                        </button>
                    </div>
                </div>
            </c:if>
            <div class="modal fade" id="addressModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-lg modal-dialog-centered">
                    <div class="modal-content">
                        <div class="modal-header border-bottom-0">
                            <h5 class="modal-title fw-bold">Địa Chỉ Của Tôi</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>

                        <div class="modal-body bg-light">

                            <div id="addressListBlock">
                                <form action="checkout" method="GET" id="selectAddressForm">
                                    <input type="hidden" name="selectedProductIds" value="${param.selectedProductIds}">

                                    <div class="list-group mb-3">
                                        <c:forEach items="${listAddresses}" var="a">
                                            <label class="list-group-item d-flex align-items-start gap-3 p-3 border-0 mb-2 rounded shadow-sm">
                                                <input class="form-check-input flex-shrink-0 mt-2" type="radio" name="selectedAddressId" value="${a.address_id}" 
                                                       ${a.address_id == address.address_id ? 'checked' : ''} style="cursor: pointer;">

                                                <div class="flex-grow-1">
                                                    <div class="d-flex justify-content-between">
                                                        <div>
                                                            <strong class="text-dark">${a.address}</strong>
                                                            <span class="text-muted mx-2">|</span>
                                                            <span class="text-muted">${a.phone}</span>
                                                        </div>
                                                        <button type="button" 
                                                                class="btn btn-link text-primary p-0 text-decoration-none small fw-bold"
                                                                data-id="${a.address_id}"
                                                                data-name="${a.address}"
                                                                data-phone="${a.phone}"
                                                                data-address="${a.full_name}"
                                                                onclick="prepareUpdate(this)">
                                                            Cập nhật
                                                        </button>
                                                    </div>
                                                    <div class="text-secondary mt-1 small">${a.full_name}</div>

                                                    <c:if test="${a.address_id == address.address_id}">
                                                        <span class="badge border text-primary mt-2">Đang chọn</span>
                                                    </c:if>
                                                </div>
                                            </label>
                                        </c:forEach>
                                    </div>
                                </form>

                                <button type="button" class="btn btn-outline-secondary w-100 py-2 border-dashed" onclick="showAddForm()">
                                    <i class="fa fa-plus me-2"></i> Thêm Địa Chỉ Mới
                                </button>
                            </div>

                            <div id="addressFormBlock" style="display: none;">
                                <h6 class="fw-bold mb-3" id="formTitle">Thêm địa chỉ mới</h6>

                                <form action="AddressServlet" method="POST">
                                    <input type="hidden" name="action" id="formAction" value="add">
                                    <input type="hidden" name="addressId" id="inputAddressId" value="0">
                                    <input type="hidden" name="redirect" value="checkout?selectedProductIds=${param.selectedProductIds}">

                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="receiverName" id="inputName" placeholder="Họ và tên" required>
                                        </div>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="phone" id="inputPhone" placeholder="Số điện thoại" required>
                                        </div>
                                        <div class="col-12">
                                            <textarea class="form-control" name="fullAddress" id="inputAddress" rows="3" placeholder="Tỉnh/Thành phố, Quận/Huyện, Phường/Xã, Số nhà..." required></textarea>
                                        </div>
                                    </div>

                                    <div class="mt-4 text-end">
                                        <button type="button" class="btn btn-outline-secondary px-4 me-2" onclick="showList()">Trở lại</button>
                                        <button type="submit" class="btn btn-primary px-4">Hoàn thành</button>
                                    </div>
                                </form>
                            </div>

                        </div>

                        <div class="modal-footer" id="modalFooter">
                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Hủy</button>
                            <button type="button" class="btn btn-primary px-4" onclick="document.getElementById('selectAddressForm').submit()">Xác nhận</button>
                        </div>
                    </div>
                </div>
            </div>

            <hr class="my-4">

            <h4 class="mb-3">Phương thức thanh toán</h4>

            <div class="my-3">
                <form id="orderForm" action="PlaceOrderServlet" method="POST">
                    <input type="hidden" name="addressId" value="${address.address_id}">
                    <input type="hidden" name="selectedProductIds" value="${param.selectedProductIds}">
                    <input type="hidden" name="totalAmount" value="${totalAmount}">

                    <c:if test="${not empty sessionScope.appliedVoucher}">
                        <input type="hidden" name="voucherCode" value="${sessionScope.appliedVoucher.code}">
                        <input type="hidden" name="discountAmount" value="${sessionScope.appliedVoucher.discountAmount}">
                    </c:if>
                    <input type="hidden" name="finalTotal" value="${finalTotal}">

                    <div class="form-check p-3 border rounded mb-2 d-flex align-items-center bg-white shadow-sm">
                        <input id="cod" name="paymentMethod" type="radio" class="form-check-input mt-0 me-3" value="COD" checked required>
                        <label class="form-check-label w-100" for="cod">
                            <span class="fw-bold text-dark"><i class="fas fa-truck me-2 text-primary"></i>Thanh toán khi nhận hàng (COD)</span>
                            <div class="text-muted small ps-4 pt-1">Bạn chỉ phải thanh toán khi đã nhận được hàng.</div>
                        </label>
                    </div>

                    <div class="form-check p-3 border rounded mb-4 d-flex align-items-center bg-white shadow-sm">
                        <input id="banking" name="paymentMethod" type="radio" class="form-check-input mt-0 me-3" value="BANKING">
                        <label class="form-check-label w-100" for="banking">
                            <span class="fw-bold text-dark"><i class="fas fa-qrcode me-2 text-primary"></i>Chuyển khoản Ngân hàng</span>
                            <div class="text-muted small ps-4 pt-1">Quét mã QR, xác nhận tự động.</div>
                        </label>
                    </div>
                </form>
            </div>

            <div class="card shadow-sm border-0 bg-light">
                <div class="card-body">
                    <p class="fw-bold mb-3 text-uppercase small text-muted"> <i class="fa fa-lock me-1"></i> Chúng tôi chấp nhận:</p>
                    <div class="d-flex flex-wrap gap-2">
                        <img class="payment-icon" width="45" src="https://mdbcdn.b-cdn.net/wp-content/plugins/woocommerce-gateway-stripe/assets/images/visa.svg" alt="Visa" />
                        <img class="payment-icon" width="45" src="https://mdbcdn.b-cdn.net/wp-content/plugins/woocommerce-gateway-stripe/assets/images/amex.svg" alt="Amex" />
                        <img class="payment-icon" width="45" src="./Assets/icon/mastercard.png" alt="Mastercard" />
                        <img class="payment-icon" width="45" src="./Assets/icon/vietcombank.png" alt="Vietcombank" />
                        <img class="payment-icon" width="45" src="./Assets/icon/vietinbank.png" alt="Vietinbank" />
                        <img class="payment-icon" width="45" src="./Assets/icon/donga.png" alt="DongA Bank" />
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-5 col-lg-4">
            <div class="checkout-summary shadow-sm">

                <h4 class="d-flex justify-content-between align-items-center mb-3">
                    <span class="text-primary">Đơn hàng</span>
                    <span class="badge bg-primary rounded-pill">${checkoutItems.size()}</span>
                </h4>

                <ul class="list-group mb-3 shadow-sm">

                    <c:forEach items="${checkoutItems}" var="item">
                        <li class="list-group-item d-flex justify-content-between lh-sm">
                            <div class="d-flex">
                                <div style="position: relative;">
                                    <img src="${pageContext.request.contextPath}/Assets/images/${item.productImage}" class="rounded me-2" style="width: 50px; height: 50px; object-fit: cover;">
                                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-secondary" style="font-size: 0.6rem;">
                                        ${item.quantity}
                                    </span>
                                </div>
                                <div class="ms-2">
                                    <h6 class="my-0 text-truncate" style="max-width: 140px;">${item.productName}</h6>
                                    <small class="text-muted">Đơn giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></small>
                                </div>
                            </div>
                            <span class="text-muted fw-bold" style="font-size: 0.9rem;">
                                <fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="₫"/>
                            </span>
                        </li>
                    </c:forEach>

                    <li class="list-group-item bg-light p-3">
                        <form id="voucherForm" action="ApplyVoucherServlet" method="POST" class="input-group">
                            <input type="hidden" name="currentTotal" value="${totalAmount}">
                            <input type="hidden" name="redirectUrl" value="checkout?selectedProductIds=${param.selectedProductIds}">

                            <input type="text" class="form-control" name="voucherCode" id="inputVoucherCode" placeholder="Mã giảm giá" required>

                            <button class="btn btn-outline-primary" type="button" data-bs-toggle="modal" data-bs-target="#voucherModal" title="Chọn mã có sẵn">
                                <i class="fas fa-ticket-alt"></i>
                            </button>

                            <button class="btn btn-secondary" type="submit">Áp dụng</button>
                        </form>

                        <c:if test="${not empty sessionScope.voucherMessage}">
                            <div class="alert alert-${sessionScope.alertType} mt-2 mb-0 p-2 small text-center">
                                ${sessionScope.voucherMessage}
                                <c:remove var="voucherMessage" scope="session"/>
                                <c:remove var="alertType" scope="session"/>
                            </div>
                        </c:if>
                    </li>

                    <c:if test="${not empty sessionScope.appliedVoucher}">
                        <li class="list-group-item d-flex justify-content-between bg-light text-success border-success">
                            <div class="d-flex align-items-center">
                                <i class="fas fa-tag me-2"></i>
                                <div>
                                    <h6 class="my-0 small fw-bold">Voucher ${sessionScope.appliedVoucher.code}</h6>
                                    <a href="ApplyVoucherServlet?action=remove&redirectUrl=checkout?selectedProductIds=${param.selectedProductIds}" 
                                       class="text-danger small text-decoration-underline" style="font-size: 0.8rem;">[Hủy bỏ]</a>
                                </div>
                            </div>
                            <span class="fw-bold">-<fmt:formatNumber value="${sessionScope.appliedVoucher.discountAmount}" type="currency" currencySymbol="₫"/></span>
                        </li>
                    </c:if>

                    <li class="list-group-item d-flex justify-content-between">
                        <span class="text-muted">Vận chuyển</span>
                        <span class="text-muted">+ 30.000 ₫</span>
                    </li>

                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        <span class="fw-bold fs-5">Tổng cộng</span>
                        <strong class="text-danger fs-4">
                            <c:set var="discount" value="${not empty sessionScope.appliedVoucher ? sessionScope.appliedVoucher.discountAmount : 0}" />
                            <c:set var="finalTotal" value="${totalAmount + 30000 - discount}" />

                            <c:if test="${finalTotal < 0}"><c:set var="finalTotal" value="0"/></c:if>

                            <fmt:formatNumber value="${finalTotal}" type="currency" currencySymbol="₫"/>
                        </strong>
                    </li>
                </ul>

                <button class="w-100 btn btn-primary btn-lg rounded-pill py-3 fw-bold text-uppercase shadow" type="button" onclick="placeOrder()">
                    Xác nhận đặt hàng
                </button>
            </div>
        </div>

        <div class="modal fade" id="voucherModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title fw-bold"><i class="fas fa-gift me-2"></i> Kho Voucher</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body bg-light p-3">
                        <c:if test="${empty listVouchers}">
                            <div class="text-center text-muted py-5">
                                <i class="far fa-sad-tear fs-1 mb-3"></i><br>
                                Hiện chưa có mã giảm giá nào khả dụng.
                            </div>
                        </c:if>

                        <c:forEach items="${listVouchers}" var="v">
                            <jsp:useBean id="now" class="java.util.Date" />
                            <c:set var="isExpired" value="${now.after(v.endDate)}" />
                            <c:set var="isNotStarted" value="${now.before(v.startDate)}" />
                            <c:set var="isOutOfStock" value="${v.quantity <= 0}" />
                            <c:set var="isValid" value="${!isExpired && !isNotStarted && !isOutOfStock && v.status}" />

                            <div class="card mb-3 border-0 shadow-sm ${isValid ? '' : 'opacity-50 grayscale'}" style="overflow: hidden;">
                                <div class="row g-0">
                                    <div class="col-4 bg-${isValid ? 'warning' : 'secondary'} d-flex flex-column align-items-center justify-content-center text-white p-2">
                                        <span class="small text-uppercase">Giảm</span>
                                        <span class="fw-bold fs-4">
                                            <fmt:formatNumber value="${v.discountAmount/1000}" type="number"/>k
                                        </span>
                                    </div>

                                    <div class="col-8">
                                        <div class="card-body p-2 position-relative">
                                            <h6 class="card-title fw-bold text-primary mb-1">${v.code}</h6>
                                            <p class="card-text small text-muted mb-1">
                                                Đơn tối thiểu: <fmt:formatNumber value="${v.minOrderValue}" type="currency" currencySymbol="₫"/>
                                            </p>
                                            <p class="card-text small text-danger mb-0" style="font-size: 0.75rem;">
                                                HSD: <fmt:formatDate value="${v.endDate}" pattern="dd/MM/yyyy"/>
                                            </p>

                                            <div class="position-absolute bottom-0 end-0 p-2">
                                                <c:choose>
                                                    <c:when test="${isValid}">
                                                        <button type="button" class="btn btn-sm btn-outline-primary px-3" onclick="selectVoucher('${v.code}')">Dùng ngay</button>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">
                                                            ${isExpired ? 'Hết hạn' : (isOutOfStock ? 'Hết lượt' : 'Chưa mở')}
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // 1. Xử lý đặt hàng (Giữ nguyên logic của bạn)
    function placeOrder() {
        var addressCard = document.querySelector('.address-card');

        if (!addressCard) {
            alert("Vui lòng nhập thông tin Người nhận & Địa chỉ trước khi đặt hàng!");
            var firstInput = document.querySelector('input[name="receiverName"]');
            if (firstInput)
                firstInput.focus();
            return;
        }

        document.getElementById('orderForm').submit();
    }

    // --- CÁC HÀM XỬ LÝ MODAL ĐỊA CHỈ (ĐÃ SỬA LỖI) ---

    // Hàm hỗ trợ chuyển đổi giao diện (Ẩn/Hiện)
    function toggleView(view) {
        var listBlock = document.getElementById('addressListBlock');
        var formBlock = document.getElementById('addressFormBlock');
        var footer = document.getElementById('modalFooter');

        if (view === 'form') {
            // Đang hiện Form, ẩn List
            listBlock.style.display = 'none';
            footer.style.display = 'none';
            formBlock.style.display = 'block';
        } else {
            // Đang hiện List, ẩn Form
            formBlock.style.display = 'none';
            listBlock.style.display = 'block';
            footer.style.display = 'flex';
        }
    }

    // 2. Hiển thị Form Thêm mới (Reset trắng form)
    function showAddForm() {
        toggleView('form'); // Chuyển sang màn hình Form

        document.getElementById('formTitle').innerText = 'Thêm Địa Chỉ Mới';
        document.getElementById('formAction').value = 'add';
        document.getElementById('inputAddressId').value = '0';

        // Xóa trắng các ô nhập
        document.getElementById('inputName').value = '';
        document.getElementById('inputPhone').value = '';
        document.getElementById('inputAddress').value = '';
    }

    // 3. Hiển thị Form Cập nhật (QUAN TRỌNG: Sửa lại tên hàm và cách lấy dữ liệu)
    // Thay vì truyền tham số, ta truyền chính cái nút bấm (buttonElement) vào
    function prepareUpdate(buttonElement) {
        toggleView('form'); // Chuyển sang màn hình Form

        // Lấy dữ liệu an toàn từ các thẻ data- trong HTML
        var id = buttonElement.getAttribute('data-id');
        var name = buttonElement.getAttribute('data-name');
        var phone = buttonElement.getAttribute('data-phone');
        var address = buttonElement.getAttribute('data-address');

        // Điền dữ liệu vào form
        document.getElementById('formTitle').innerText = 'Cập Nhật Địa Chỉ';
        document.getElementById('formAction').value = 'update';
        document.getElementById('inputAddressId').value = id;
        document.getElementById('inputName').value = name;
        document.getElementById('inputPhone').value = phone;
        document.getElementById('inputAddress').value = address;
    }

    // 4. Quay lại danh sách
    function showList() {
        toggleView('list'); // Chuyển về màn hình List
    }
    function selectVoucher(code) {
        // 1. Điền mã vào ô input
        document.getElementById('inputVoucherCode').value = code;

        // 2. Đóng Modal (Dùng Bootstrap 5 API hoặc click vào nút đóng)
        var modalEl = document.getElementById('voucherModal');
        var modal = bootstrap.Modal.getInstance(modalEl);
        modal.hide();

        // 3. Tự động Submit form luôn cho tiện (hoặc để user tự bấm Áp dụng)
        // document.getElementById('voucherForm').submit(); // Bỏ comment dòng này nếu muốn chọn là áp dụng luôn
    }

</script>