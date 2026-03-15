<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    /* Thanh trạng thái đơn hàng */
    .track-line {
        height: 4px !important;
        background-color: #ddd;
        position: relative;
        border-radius: 10px;
        margin-top: 20px;
        margin-bottom: 40px;
    }
    .track-line .step {
        width: 25%; /* 4 bước: 25% mỗi bước */
        height: 100%;
        position: absolute;
        top: 0;
        left: 0;
        background-color: #28a745; /* Màu xanh */
        border-radius: 10px;
    }
    .track-dot {
        width: 20px;
        height: 20px;
        border-radius: 50%;
        background-color: #ddd;
        position: absolute;
        top: -8px;
        z-index: 1;
    }
    .track-dot.active {
        background-color: #28a745;
        box-shadow: 0 0 0 4px #c3e6cb;
    }
    .track-text {
        position: absolute;
        top: 20px;
        transform: translateX(-50%);
        font-size: 12px;
        font-weight: bold;
        color: #999;
        white-space: nowrap;
    }
    .track-text.active {
        color: #28a745;
    }

    /* Vị trí các chấm */
    .dot-1 {
        left: 0%;
    }
    .dot-2 {
        left: 33%;
    }
    .dot-3 {
        left: 66%;
    }
    .dot-4 {
        left: 100%;
    }
</style>

<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <a href="my-orders" class="text-decoration-none text-muted mb-2 d-inline-block">
                <i class="fas fa-arrow-left me-1"></i> Trở lại danh sách
            </a>
            <h3 class="fw-bold text-uppercase m-0">Chi tiết đơn hàng #${order.order_id}</h3>
            <span class="text-muted small">Ngày đặt: ${order.created_at}</span>
        </div>

        <c:choose>
            <c:when test="${order.status == 'Pending'}">
                <span class="badge bg-warning text-dark fs-6 px-3 py-2">Chờ Duyệt</span>
            </c:when>
            <c:when test="${order.status == 'Shipping'}">
                <span class="badge bg-primary fs-6 px-3 py-2">Đang Giao Hàng</span>
            </c:when>
            <c:when test="${order.status == 'Completed'}">
                <span class="badge bg-success fs-6 px-3 py-2">Giao Thành Công</span>
            </c:when>
            <c:otherwise>
                <span class="badge bg-danger fs-6 px-3 py-2">Đã Hủy</span>
            </c:otherwise>
        </c:choose>
    </div>

    <c:if test="${order.status != 'Cancelled'}">
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-body p-5">
                <div class="track-line">
                    <div class="step" style="width:
                         ${order.status == 'Pending' ? '0%' : 
                           (order.status == 'Shipping' ? '50%' : '100%')}">
                    </div>

                    <div class="track-dot dot-1 active"></div>
                    <div class="track-text active" style="left: 0%;">Đặt Đơn</div>

                    <div class="track-dot dot-2 ${order.status != 'Pending' ? 'active' : ''}"></div>
                    <div class="track-text ${order.status != 'Pending' ? 'active' : ''}" style="left: 33%;">Đã Duyệt</div>

                    <div class="track-dot dot-3 ${order.status == 'Shipping' || order.status == 'Completed' ? 'active' : ''}"></div>
                    <div class="track-text ${order.status == 'Shipping' || order.status == 'Completed' ? 'active' : ''}" style="left: 66%;">Đang Giao</div>

                    <div class="track-dot dot-4 ${order.status == 'Completed' ? 'active' : ''}"></div>
                    <div class="track-text ${order.status == 'Completed' ? 'active' : ''}" style="left: 100%;">Hoàn Thành</div>
                </div>
            </div>
        </div>
    </c:if>

    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-white fw-bold py-3">Danh sách sản phẩm</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="bg-light">
                            <tr>
                                <th class="ps-4">Sản phẩm</th>
                                <th class="text-center">Giá mua</th>
                                <th class="text-center">Số lượng</th>
                                <th class="text-end pe-4">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${listItems}" var="item">
                                <tr>
                                    <td class="ps-4">
                                        <div class="d-flex align-items-center">
                                            <img src="${pageContext.request.contextPath}/Assets/images/${item.productImage}" class="rounded border me-3" style="width: 60px; height: 60px; object-fit: cover;">
                                            <div>
                                                <p class="mb-0 fw-bold text-dark">${item.productName}</p>
                                                <small class="text-muted">Mã SP: ${item.product_id}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="text-center">
                                        <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/>
                                    </td>
                                    <td class="text-center">x${item.quantity}</td>
                                    <td class="text-end pe-4 fw-bold text-primary">
                                        <fmt:formatNumber value="${item.price * item.quantity}" type="currency" currencySymbol="₫"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-lg-4">

            <div class="card shadow-sm border-0 mb-4">
                <div class="card-header bg-white fw-bold py-3">Địa Chỉ Nhận Hàng</div>
                <div class="card-body">
                    <h6 class="fw-bold">${user.name}</h6> <p class="mb-1 text-muted small">(Thông tin địa chỉ chi tiết được lưu trong hệ thống)</p>

                </div>
            </div>

            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Tổng tiền hàng</span>
                        <span>...</span> </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Phí vận chuyển</span>
                        <span>30.000 ₫</span>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Voucher giảm giá</span>
                        <span class="text-success">- ... ₫</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="fw-bold fs-5">Thành tiền</span>
                        <span class="fw-bold fs-4 text-danger">
                            <fmt:formatNumber value="${order.total_amount}" type="currency" currencySymbol="₫"/>
                        </span>
                    </div>

                    <c:if test="${order.status == 'Pending'}">
                        <div class="mt-4">
                            <a href="my-orders?action=cancel&id=${order.order_id}" 
                               class="btn btn-outline-danger w-100 py-2" 
                               onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này không? Hành động này sẽ hoàn trả số lượng sản phẩm vào kho.');">
                                Hủy Đơn Hàng
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function cancelOrder() {
        if (confirm("Bạn có chắc chắn muốn hủy đơn hàng này không?")) {
            // Gửi request hủy đơn (Cần tạo Servlet xử lý việc này nếu muốn)
            // Hoặc đơn giản là thông báo liên hệ admin
            alert("Vui lòng liên hệ hotline để hủy đơn hàng nhanh nhất!");
        }
    }
</script>