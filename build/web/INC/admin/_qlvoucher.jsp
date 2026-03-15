<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Voucher */
    :root {
        --main-green: #28a745;
    }

    /* Style cho Mã Code nhìn giống coupon */
    .code-badge {
        font-family: 'Courier New', monospace;
        font-weight: 800;
        color: #d63384; /* Màu hồng đậm nổi bật */
        background-color: #fce4ec;
        border: 2px dashed #f8bbd0;
        padding: 4px 12px;
        border-radius: 4px;
        letter-spacing: 1px;
    }

    /* Nút hành động */
    .btn-action {
        width: 32px;
        height: 32px;
        border-radius: 6px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: none;
        transition: 0.2s;
    }
    .btn-edit {
        background-color: #e3f2fd;
        color: #1976d2;
    }
    .btn-edit:hover {
        background-color: #1976d2;
        color: white;
    }

    .btn-delete {
        background-color: #ffebee;
        color: #d32f2f;
    }
    .btn-delete:hover {
        background-color: #d32f2f;
        color: white;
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
                                <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Voucher</p>
                                <h2 class="fw-bold m-0 text-success">Voucher Management</h2>
                                <p class="desc text-muted small">Quản lý mã giảm giá và khuyến mãi</p>
                            </div>

                            <div class="d-flex gap-2">
                                <form action="adminvoucher" method="GET" class="d-flex bg-white p-1 rounded border shadow-sm">
                                    <input type="text" name="keyword" class="form-control border-0 shadow-none" placeholder="Tìm mã voucher..." value="${param.keyword}">
                                    <button type="submit" class="btn btn-success rounded"><i class="fas fa-search"></i></button>
                                </form>

                                <button type="button" class="btn btn-success fw-bold shadow-sm d-flex align-items-center" onclick="openAddModal()">
                                    <i class="fas fa-plus me-2"></i> Thêm Mới
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0 w-100 align-middle">
                                    <thead class="bg-light">
                                        <tr>
                                            <th class="ps-4 py-3">Mã Voucher</th>
                                            <th class="text-end">Giảm Giá</th>
                                            <th class="text-end">Đơn Tối Thiểu</th>
                                            <th class="text-center">Số Lượng</th>
                                            <th class="text-center">Thời Gian</th>
                                            <th class="text-center">Trạng Thái</th>
                                            <th class="text-center">Hành Động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty listVouchers}">
                                            <tr><td colspan="7" class="text-center py-5 text-muted">Chưa có mã giảm giá nào.</td></tr>
                                        </c:if>

                                        <c:forEach items="${listVouchers}" var="v">
                                            <tr>
                                                <td class="ps-4">
                                                    <span class="code-badge">${v.code}</span>
                                                </td>
                                                <td class="text-end text-success fw-bold">
                                                    <fmt:formatNumber value="${v.discountAmount}" type="currency" currencySymbol="₫"/>
                                                </td>
                                                <td class="text-end small text-muted">
                                                    <fmt:formatNumber value="${v.minOrderValue}" type="currency" currencySymbol="₫"/>
                                                </td>
                                                <td class="text-center">
                                                    <span class="badge ${v.quantity > 0 ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'} rounded-pill px-3">
                                                        ${v.quantity}
                                                    </span>
                                                </td>
                                                <td class="text-center small text-secondary">
                                                    <div>${v.startDate}</div>
                                                    <div class="text-muted" style="font-size: 0.75rem;"><i class="fas fa-arrow-down mx-1"></i></div>
                                                    <div>${v.endDate}</div>
                                                </td>
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${v.status}">
                                                            <span class="badge bg-success border border-success">Hoạt động</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary border border-secondary">Đã khóa</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-center">
                                                    <button class="btn-action btn-edit me-1" 
                                                            title="Sửa"
                                                            data-id="${v.id}"
                                                            data-code="${v.code}"
                                                            data-discount="${v.discountAmount}"
                                                            data-min="${v.minOrderValue}"
                                                            data-qty="${v.quantity}"
                                                            data-start="<fmt:formatDate value='${v.startDate}' pattern='yyyy-MM-dd'/>" 
                                                            data-end="<fmt:formatDate value='${v.endDate}' pattern='yyyy-MM-dd'/>"
                                                            data-status="${v.status}"
                                                            onclick="openEditModal(this)">
                                                        <i class="fas fa-pen small"></i>
                                                    </button>

                                                    <form action="adminvoucher" method="POST" style="display:inline;" onsubmit="return confirm('CẢNH BÁO: Bạn có chắc chắn muốn xóa mã [${v.code}]?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${v.id}">
                                                        <button type="submit" class="btn-action btn-delete" title="Xóa">
                                                            <i class="fas fa-trash small"></i>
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
                </main>
            </div>

            <c:import url="/INC/admin/_footeradmin.jsp"/>

        </div>
    </div>

    <div class="modal fade" id="voucherModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg">
                <form action="adminvoucher" method="POST">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title fw-bold" id="modalTitle">THÊM VOUCHER MỚI</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body p-4">
                        <input type="hidden" name="action" id="formAction" value="add">
                        <input type="hidden" name="id" id="voucherId" value="0">

                        <div class="mb-3">
                            <label class="fw-bold mb-1">Mã Voucher (Code)</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-success text-success"><i class="fas fa-ticket-alt"></i></span>
                                <input type="text" class="form-control form-control-lg text-uppercase fw-bold border-success" name="code" id="inputCode" required placeholder="VD: SALE50">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="fw-bold mb-1">Số Tiền Giảm (VNĐ)</label>
                                <input type="number" class="form-control" name="discount" id="inputDiscount" required min="0">
                            </div>
                            <div class="col-md-6">
                                <label class="fw-bold mb-1">Đơn hàng tối thiểu</label>
                                <input type="number" class="form-control" name="minOrder" id="inputMinOrder" value="0" min="0">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="fw-bold mb-1">Số Lượng Phát Hành</label>
                            <input type="number" class="form-control" name="quantity" id="inputQty" value="100" min="1">
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="fw-bold mb-1">Ngày Bắt Đầu</label>
                                <input type="date" class="form-control" name="startDate" id="inputStart" required>
                            </div>
                            <div class="col-md-6">
                                <label class="fw-bold mb-1">Ngày Kết Thúc</label>
                                <input type="date" class="form-control" name="endDate" id="inputEnd" required>
                            </div>
                        </div>

                        <div class="form-check form-switch ps-5 mt-3">
                            <input class="form-check-input" type="checkbox" name="status" id="inputStatus" checked style="transform: scale(1.3);">
                            <label class="form-check-label ms-2 fw-bold text-success" for="inputStatus">Kích hoạt ngay</label>
                        </div>
                    </div>

                    <div class="modal-footer bg-light border-0">
                        <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">Đóng</button>
                        <button type="submit" class="btn btn-success px-4 fw-bold shadow-sm">Lưu Dữ Liệu</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        var myModalEl = document.getElementById('voucherModal');
        var myModal = new bootstrap.Modal(myModalEl);

        // Hàm hỗ trợ format số về float để gán vào input number
        function cleanNum(str) {
            return parseFloat(str);
        }

        // 1. Mở Modal Thêm Mới
        function openAddModal() {
            document.getElementById('modalTitle').innerText = 'THÊM VOUCHER MỚI';
            document.getElementById('formAction').value = 'add';
            document.getElementById('voucherId').value = '0';

            // Reset form
            document.getElementById('inputCode').value = '';
            document.getElementById('inputDiscount').value = '';
            document.getElementById('inputMinOrder').value = '0';
            document.getElementById('inputQty').value = '100';
            document.getElementById('inputStatus').checked = true;

            // Set ngày bắt đầu là hôm nay
            document.getElementById('inputStart').value = new Date().toISOString().split('T')[0];
            document.getElementById('inputEnd').value = '';

            myModal.show();
        }

        // 2. Mở Modal Sửa
        function openEditModal(btn) {
            document.getElementById('modalTitle').innerText = 'CẬP NHẬT VOUCHER';
            document.getElementById('formAction').value = 'update';

            // Lấy dữ liệu từ data-attributes
            document.getElementById('voucherId').value = btn.getAttribute('data-id');
            document.getElementById('inputCode').value = btn.getAttribute('data-code');

            document.getElementById('inputDiscount').value = cleanNum(btn.getAttribute('data-discount'));
            document.getElementById('inputMinOrder').value = cleanNum(btn.getAttribute('data-min'));
            document.getElementById('inputQty').value = btn.getAttribute('data-qty');

            // Gán ngày tháng (định dạng yyyy-MM-dd từ server)
            document.getElementById('inputStart').value = btn.getAttribute('data-start');
            document.getElementById('inputEnd').value = btn.getAttribute('data-end');

            // Status
            var status = btn.getAttribute('data-status');
            document.getElementById('inputStatus').checked = (status === 'true');

            myModal.show();
        }
    </script>
</body>