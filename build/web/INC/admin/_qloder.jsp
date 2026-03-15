<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Order (Giữ lại tông màu xanh bạn thích) */
    :root {
        --main-green: #28a745;
    }

    .badge-status {
        padding: 6px 12px;
        border-radius: 30px;
        font-weight: 600;
        font-size: 0.75rem;
    }
    .badge-pending {
        background-color: #fff8e1;
        color: #b78a06;
    }
    .badge-shipping {
        background-color: #e0f7fa;
        color: #00838f;
    }
    .badge-completed {
        background-color: #e8f5e9;
        color: #2e7d32;
    }
    .badge-cancelled {
        background-color: #ffebee;
        color: #c62828;
    }

    .order-id {
        font-family: monospace;
        font-weight: bold;
        color: var(--main-green);
        background: #f1f8f3;
        padding: 4px 8px;
        border-radius: 4px;
    }

    .table-hover tbody tr:hover {
        background-color: #f8fff9;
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
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Orders</p>
                                <h2 class="fw-bold m-0 text-success">Order Management</h2>
                                <p class="desc text-muted small">Theo dõi và xử lý đơn hàng</p>
                            </div>
                            <form action="adminorder" method="GET" class="d-flex bg-white shadow-sm rounded p-1">
                                <input type="text" name="keyword" class="form-control border-0 shadow-none" placeholder="Tìm mã đơn..." value="${param.keyword}">
                                <button type="submit" class="btn btn-success"><i class="fas fa-search"></i></button>
                            </form>
                        </div>
                    </div>

                    <div class="mb-4">
                        <ul class="nav nav-tabs border-bottom-0">
                            <li class="nav-item"><a class="nav-link active text-success fw-bold border-bottom border-success" href="#">Tất cả</a></li>
                            <li class="nav-item"><a class="nav-link text-muted" href="#">Chờ xử lý</a></li>
                            <li class="nav-item"><a class="nav-link text-muted" href="#">Đang giao</a></li>
                            <li class="nav-item"><a class="nav-link text-muted" href="#">Hoàn thành</a></li>
                        </ul>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0 align-middle">
                                    <thead class="bg-light">
                                        <tr>
                                            <th class="ps-4 py-3">Mã Đơn (#ID)</th>
                                            <th>Khách hàng</th>
                                            <th class="text-end">Tổng tiền</th>
                                            <th class="text-center">Ngày đặt</th>
                                            <th class="text-center">Trạng thái</th>
                                            <th class="text-center pe-4">Hành động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty listOrders}">
                                            <tr><td colspan="6" class="text-center py-4 text-muted">Không có đơn hàng nào.</td></tr>
                                        </c:if>

                                        <c:forEach items="${listOrders}" var="o">
                                            <tr>
                                                <td class="ps-4">
                                                    <span class="order-id">#${o.order_id}</span>
                                                </td>
                                                <td><span class="fw-bold text-dark">User: ${o.user_id}</span></td>
                                                <td class="text-end fw-bold text-success">
                                                    <fmt:formatNumber value="${o.total_amount}" type="currency" currencySymbol="₫"/>
                                                </td>
                                                <td class="text-center small text-muted">${o.created_at}</td>
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${o.status == 'Pending'}">
                                                            <span class="badge-status badge-pending">Chờ duyệt</span>
                                                        </c:when>
                                                        <c:when test="${o.status == 'Shipping'}">
                                                            <span class="badge-status badge-shipping">Đang giao</span>
                                                        </c:when>
                                                        <c:when test="${o.status == 'Completed'}">
                                                            <span class="badge-status badge-completed">Hoàn thành</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-cancelled">Đã hủy</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-center pe-4">
                                                    <a href="adminorder?action=view&id=${o.order_id}" class="btn btn-sm btn-outline-success rounded-circle" style="width: 32px; height: 32px; padding: 0; line-height: 30px;">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
            <c:import url="/INC/admin/_footeradmin.jsp"/>
        </div>
    </div>
</body>
</html>