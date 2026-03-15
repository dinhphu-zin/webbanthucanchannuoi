<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    .custom-checkbox {
        width: 20px;
        height: 20px;
        cursor: pointer;
    }
    .quantity-input {
        width: 50px !important;
        text-align: center;
        border: 1px solid #ced4da;
        margin: 0 5px;
    }
    .btn-qty {
        width: 30px;
        height: 30px;
        padding: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        border: 1px solid #ced4da;
        background: #fff;
    }
    .btn-qty:hover {
        background: #f8f9fa;
    }
    /* Cố định thanh thanh toán khi cuộn */
    .summary-card {
        position: sticky;
        top: 20px;
    }
</style>

<div class="container-fluid py-5 bg-light">
    <div class="container">

        <h3 class="mb-4 fw-bold text-uppercase">Giỏ hàng của bạn</h3>

        <c:if test="${empty cartItems}">
            <div class="text-center py-5 bg-white rounded shadow-sm">
                <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-cart-2130356-1800917.png" alt="Empty" style="width: 150px;">
                <h4 class="mt-3">Giỏ hàng trống</h4>
                <a href="home" class="btn btn-primary mt-2">Mua sắm ngay</a>
            </div>
        </c:if>

        <c:if test="${not empty cartItems}">
            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="card shadow-sm border-0">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table align-middle mb-0">
                                    <thead class="bg-light text-uppercase small fw-bold">
                                        <tr>
                                            <th style="width: 50px;" class="ps-4">
                                                <input type="checkbox" id="selectAll" class="custom-checkbox" onclick="toggleAll(this)">
                                            </th>
                                            <th style="width: 100px;">Ảnh</th>
                                            <th>Sản phẩm</th>
                                            <th>Đơn giá</th>
                                            <th>Số lượng</th>
                                            <th>Tổng</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${cartItems}" var="item">
                                            <tr>
                                                <td class="ps-4">
                                                    <input type="checkbox" 
                                                           name="selectedItem" 
                                                           value="${item.productId}"
                                                           data-raw-total="${item.totalPrice}" 
                                                           class="custom-checkbox item-checkbox"
                                                           onclick="tinhTongTien()">
                                                </td>

                                                <td>
                                                    <img src="${pageContext.request.contextPath}/Assets/images/${item.productImage}" 
                                                         alt="${item.productName}" 
                                                         class="rounded border" style="width: 70px; height: 70px; object-fit: cover;">
                                                </td>

                                                <td>
                                                    <span class="fw-bold text-dark">${item.productName}</span>
                                                </td>

                                                <td>
                                                    <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/>
                                                </td>

                                                <td>
                                                    <div class="d-flex align-items-center justify-content-center">

                                                        <form action="cart" method="POST">
                                                            <input type="hidden" name="action" value="update">
                                                            <input type="hidden" name="id_product" value="${item.productId}">
                                                            <input type="hidden" name="quantity" value="${item.quantity - 1}">
                                                            <button type="submit" class="btn-qty text-dark me-2">
                                                                <i class="fa fa-minus small">-</i>
                                                            </button>
                                                        </form>

                                                        <form action="cart" method="POST" class="d-flex align-items-center">
                                                            <input type="hidden" name="action" value="update">
                                                            <input type="hidden" name="id_product" value="${item.productId}">

                                                            <input type="number" name="quantity" value="${item.quantity}" min="1" 
                                                                   class="quantity-input form-control p-1 text-center" 
                                                                   style="width: 50px;">
                                                        </form>

                                                        <form action="cart" method="POST">
                                                            <input type="hidden" name="action" value="update">
                                                            <input type="hidden" name="id_product" value="${item.productId}">
                                                            <input type="hidden" name="quantity" value="${item.quantity + 1}">
                                                            <button type="submit" class="btn-qty text-dark ms-2">
                                                                <i class="fa fa-plus small">+</i>
                                                            </button>
                                                        </form>

                                                    </div>
                                                </td>

                                                <td class="fw-bold text-primary">
                                                    <fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="₫"/>
                                                </td>

                                                <td>
                                                    <form action="cart" method="POST">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id_product" value="${item.productId}">
                                                        <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xóa?')">
                                                            <i class="fa fa-trash"></i> Xóa
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card shadow-sm border-0 summary-card">
                        <div class="card-body p-4">
                            <h5 class="card-title fw-bold mb-4">Thanh toán</h5>

                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Đã chọn:</span>
                                <span class="fw-bold" id="countDisplay">0 sản phẩm</span>
                            </div>

                            <div class="d-flex justify-content-between mb-4">
                                <span class="text-muted">Tổng tiền hàng:</span>
                                <span class="h4 fw-bold text-danger" id="totalDisplay">0 ₫</span>
                            </div>

                            <form id="checkoutForm" action="checkout" method="GET">
                                <input type="hidden" name="selectedProductIds" id="selectedProductIds">
                                <button type="button" onclick="submitCheckout()" class="btn btn-primary w-100 py-3 fw-bold text-uppercase">
                                    Mua Hàng
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
    </div>
</div>

<script>
    // Hàm format tiền tệ
    function formatMoney(amount) {
        return new Intl.NumberFormat('vi-VN', {style: 'currency', currency: 'VND'}).format(amount);
    }

    // Chọn tất cả
    function toggleAll(source) {
        let checkboxes = document.querySelectorAll('.item-checkbox');
        checkboxes.forEach(cb => cb.checked = source.checked);
        tinhTongTien();
    }

    // Tính tổng tiền dựa trên checkbox
    function tinhTongTien() {
        let checkboxes = document.querySelectorAll('.item-checkbox');
        let total = 0;
        let count = 0;

        checkboxes.forEach(cb => {
            if (cb.checked) {
                // Lấy giá trị thô (double) từ data-raw-total, KHÔNG lấy text hiển thị
                // Đây là mấu chốt để tránh lỗi NaN
                let rawPrice = parseFloat(cb.getAttribute('data-raw-total'));
                total += rawPrice;
                count++;
            }
        });

        // Hiển thị ra màn hình
        document.getElementById('totalDisplay').innerText = formatMoney(total);
        document.getElementById('countDisplay').innerText = count + " sản phẩm";
    }

    // Gửi đơn hàng
    function submitCheckout() {
        let checkboxes = document.querySelectorAll('.item-checkbox');
        let ids = [];
        checkboxes.forEach(cb => {
            if (cb.checked) {
                ids.push(cb.value);
            }
        });

        if (ids.length === 0) {
            alert("Bạn chưa chọn sản phẩm nào!");
            return;
        }
        document.getElementById('selectedProductIds').value = ids.join(",");
        document.getElementById('checkoutForm').submit();
    }
    function toggleAll(source) {
        let checkboxes = document.querySelectorAll('.item-checkbox');
        checkboxes.forEach(cb => cb.checked = source.checked);
        tinhTongTien();
    }

// 2. [MỚI] Hàm kiểm tra trạng thái các checkbox con
    function checkSelectAll() {
        let selectAllCb = document.getElementById('selectAll');
        let checkboxes = document.querySelectorAll('.item-checkbox');

        // Kiểm tra xem tất cả có đang được check không
        let allChecked = true;
        checkboxes.forEach(cb => {
            if (!cb.checked)
                allChecked = false;
        });

        selectAllCb.checked = allChecked;
        tinhTongTien(); // Tính lại tiền luôn
    }
</script>
<script>
    // 1. Hàm định dạng tiền tệ (VND)
    function formatCurrency(amount) {
        return new Intl.NumberFormat('vi-VN', {style: 'currency', currency: 'VND'}).format(amount);
    }

    // 2. Hàm xử lý Checkbox "Chọn tất cả"
    function toggleAll(source) {
        const checkboxes = document.querySelectorAll('.item-checkbox');
        checkboxes.forEach(cb => {
            cb.checked = source.checked;
        });
        tinhTongTien();
    }

    // 3. Hàm tính tổng tiền các món được chọn
    function tinhTongTien() {
        let total = 0;
        let count = 0;
        const checkboxes = document.querySelectorAll('.item-checkbox:checked');

        checkboxes.forEach(cb => {
            // Lấy giá trị từ data-raw-total (giá trị thô chưa format)
            total += parseFloat(cb.dataset.rawTotal);
            count++;
        });

        // Cập nhật giao diện
        document.getElementById('totalDisplay').innerText = formatCurrency(total);
        document.getElementById('countDisplay').innerText = count + ' sản phẩm';

        // Cập nhật trạng thái nút "Chọn tất cả" nếu user bỏ chọn 1 món lẻ
        const allCheckboxes = document.querySelectorAll('.item-checkbox');
        document.getElementById('selectAll').checked = (checkboxes.length === allCheckboxes.length && allCheckboxes.length > 0);
    }

    // 4. Hàm xử lý khi bấm Mua Hàng
    function submitCheckout() {
        const checkboxes = document.querySelectorAll('.item-checkbox:checked');

        if (checkboxes.length === 0) {
            alert("Vui lòng chọn ít nhất một sản phẩm để thanh toán!");
            return;
        }

        // Lấy danh sách ID các sản phẩm đã chọn
        const selectedIds = Array.from(checkboxes).map(cb => cb.value).join(',');

        // Gán vào input ẩn và submit form
        document.getElementById('selectedProductIds').value = selectedIds;
        document.getElementById('checkoutForm').submit();
    }
</script>