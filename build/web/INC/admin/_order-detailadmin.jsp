<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Detail */
    :root {
        --main-green: #28a745;
    }

    /* Card Box Styles */
    .card-box {
        border: none;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        overflow: hidden;
        margin-bottom: 20px;
    }
    .card-header-green {
        background-color: var(--main-green);
        color: white;
        padding: 15px 20px;
        font-weight: bold;
        text-transform: uppercase;
        font-size: 0.9rem;
        display: flex;
        align-items: center;
    }

    /* Nút Quay lại */
    .btn-back {
        text-decoration: none;
        color: #6c757d;
        font-weight: 600;
        transition: 0.2s;
        display: inline-flex;
        align-items: center;
    }
    .btn-back:hover {
        color: var(--main-green);
        transform: translateX(-3px);
    }

    /* Card Trạng Thái Dynamic */
    .status-card {
        padding: 25px;
        color: #444;
        border-left: 5px solid #ccc;
        background: white;
    }

    .status-Pending {
        border-left-color: #ffc107;
        background-color: #fffbf2;
    }
    .status-Pending h2 {
        color: #d39e00;
    }

    .status-Shipping {
        border-left-color: #0dcaf0;
        background-color: #f0fbff;
    }
    .status-Shipping h2 {
        color: #0aa2c0;
    }

    .status-Completed {
        border-left-color: #198754;
        background-color: #f1f8f3;
    }
    .status-Completed h2 {
        color: #198754;
    }

    .status-Cancelled {
        border-left-color: #dc3545;
        background-color: #fff5f5;
    }
    .status-Cancelled h2 {
        color: #dc3545;
    }

    /* Table Detail */
    .table-detail th {
        background-color: #f8f9fa;
        text-transform: uppercase;
        font-size: 0.8rem;
        color: #666;
        font-weight: 700;
    }
    .table-detail td {
        vertical-align: middle;
    }
</style>

<body>
    <div class="admin-wrapper">

        <div class="sidebar-container">
            <c:import url="/INC/admin/_navbaradmin.jsp"/>
        </div>

        <div class="main-content-wrapper">

            <c:import url="/INC/admin/_headeradmin.jsp"/>

            <div class="page-content">
                <main class="content">

                    <div class="content-header mb-4">
                        <div class="d-flex justify-content-between align-items-end">
                            <div>
                                <a href="adminorder" class="btn-back mb-2 small text-uppercase">
                                    <i class="fas fa-arrow-left me-2"></i>Quay lại danh sách
                                </a>
                                <h2 class="fw-bold m-0 text-dark">Chi Tiết Đơn Hàng <span class="text-success">#${order.order_id}</span></h2>
                                <p class="text-muted mb-0 small">Ngày đặt hàng: <span class="fw-bold">${order.created_at}</span></p>
                            </div>

                            <button class="btn btn-outline-secondary btn-sm shadow-sm" onclick="window.print()">
                                <i class="fas fa-print me-2"></i>In Hóa Đơn
                            </button>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-lg-8">
                            <div class="card card-box">
                                <div class="card-header-green">
                                    <i class="fas fa-shopping-bag me-2"></i>Danh Sách Sản Phẩm
                                </div>
                                <div class="card-body p-0">
                                    <div class="table-responsive">
                                        <table class="table table-detail mb-0">
                                            <thead>
                                                <tr>
                                                    <th class="ps-4 py-3">Sản phẩm</th>
                                                    <th class="text-end py-3">Đơn giá</th>
                                                    <th class="text-center py-3">Số lượng</th>
                                                    <th class="text-end pe-4 py-3">Thành tiền</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach items="${listItems}" var="item">
                                                    <tr>
                                                        <td class="ps-4 py-3">
                                                            <div class="d-flex align-items-center">
                                                                <img src="Assets/images/${item.productImage}" class="rounded border me-3" 
                                                                     style="width: 55px; height: 55px; object-fit: cover;"
                                                                     onerror="this.src='https://via.placeholder.com/55'">
                                                                <div>
                                                                    <div class="fw-bold text-dark mb-1">${item.productName}</div>
                                                                    <span class="badge bg-light text-secondary border">ID: ${item.product_id}</span>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td class="text-end text-muted">
                                                            <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/>
                                                        </td>
                                                        <td class="text-center">
                                                            <span class="fw-bold">x${item.quantity}</span>
                                                        </td>
                                                        <td class="text-end pe-4 fw-bold text-success">
                                                            <fmt:formatNumber value="${item.price * item.quantity}" type="currency" currencySymbol="₫"/>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                            <tfoot class="bg-light">
                                                <tr>
                                                    <td colspan="3" class="text-end fw-bold py-3 text-secondary text-uppercase" style="letter-spacing: 1px;">Tổng Thanh Toán:</td>
                                                    <td class="text-end pe-4 fw-bold text-danger fs-5 py-3">
                                                        <fmt:formatNumber value="${order.total_amount}" type="currency" currencySymbol="₫"/>
                                                    </td>
                                                </tr>
                                            </tfoot>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-4">
                            <div class="card card-box status-card status-${order.status}">
                                <div class="text-uppercase small fw-bold text-muted mb-2">Trạng Thái Đơn Hàng</div>
                                <h3 class="fw-bold m-0 mb-3 display-6" style="font-size: 1.5rem;">
                                    <c:choose>
                                        <c:when test="${order.status == 'Pending'}"><i class="fas fa-clock me-2"></i>CHỜ DUYỆT</c:when>
                                        <c:when test="${order.status == 'Shipping'}"><i class="fas fa-truck me-2"></i>ĐANG GIAO</c:when>
                                        <c:when test="${order.status == 'Completed'}"><i class="fas fa-check-circle me-2"></i>HOÀN THÀNH</c:when>
                                        <c:otherwise><i class="fas fa-times-circle me-2"></i>ĐÃ HỦY</c:otherwise>
                                    </c:choose>
                                </h3>
                                <div class="d-grid gap-2">
                                    <c:if test="${order.status == 'Pending'}">
                                        <form action="adminorder" method="POST">
                                            <input type="hidden" name="orderId" value="${order.order_id}">
                                            <button type="submit" name="action" value="approve" class="btn btn-success w-100 py-2 fw-bold shadow-sm mb-2">
                                                <i class="fas fa-check me-2"></i>DUYỆT ĐƠN
                                            </button>
                                            <button type="submit" name="action" value="cancel" class="btn btn-outline-danger w-100 py-2" onclick="return confirm('Bạn chắc chắn muốn hủy đơn này? Hành động không thể hoàn tác.')">
                                                <i class="fas fa-times me-2"></i>Hủy Đơn Hàng
                                            </button>
                                        </form>
                                    </c:if>

                                    <c:if test="${order.status == 'Shipping'}">
                                        <form action="adminorder" method="POST">
                                            <input type="hidden" name="orderId" value="${order.order_id}">
                                            <button type="submit" name="action" value="complete" class="btn btn-primary w-100 py-2 fw-bold shadow-sm text-white">
                                                <i class="fas fa-check-double me-2"></i>XÁC NHẬN ĐÃ GIAO
                                            </button>
                                        </form>
                                    </c:if>

                                    <c:if test="${order.status == 'Completed' || order.status == 'Cancelled'}">
                                        <div class="alert alert-light border text-center mb-0 small text-muted">
                                            <i class="fas fa-lock me-1"></i> Đơn hàng đã đóng.
                                        </div>
                                    </c:if>
                                </div>
                            </div>

                            <div class="card card-box">
                                <div class="card-header-green">
                                    <i class="fas fa-user-circle me-2"></i>Thông Tin Khách Hàng
                                </div>
                                <div class="card-body p-4">
                                    <div class="d-flex align-items-center mb-4">
                                        <div class="bg-success bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center text-success fw-bold me-3" style="width: 50px; height: 50px; font-size: 1.4rem;">
                                            ${userOrder.name.substring(0,1).toUpperCase()}
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark">${userOrder.name}</div>
                                            <div class="small text-muted"><i class="fas fa-envelope me-1"></i>${userOrder.email}</div>
                                        </div>
                                    </div>

                                    <hr class="text-muted opacity-25">

                                    <div class="mt-3">
                                        <small class="text-uppercase text-muted fw-bold" style="font-size: 0.75rem;">Địa chỉ nhận hàng</small>
                                        <div class="mt-2 p-3 bg-light rounded border border-light">
                                            <div class="fw-bold text-primary mb-2">
                                                <i class="fas fa-user me-2"></i>${shipAddress.address}
                                            </div>
                                            <div class="mb-2 text-dark">
                                                <i class="fas fa-phone-alt me-2 text-secondary"></i>${shipAddress.phone}
                                            </div>
                                            <div class="text-dark" style="line-height: 1.4;">
                                                <i class="fas fa-map-marker-alt me-2 text-danger"></i>${shipAddress.address}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </main>
            </div>
            <c:import url="/INC/admin/_footeradmin.jsp"/>
        </div>
    </div>
</body>