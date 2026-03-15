<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Product */
    :root { --main-green: #28a745; }

    /* Ảnh sản phẩm thumbnail */
    .product-img {
        width: 50px;
        height: 50px;
        object-fit: cover;
        border-radius: 8px;
        border: 1px solid #e0e0e0;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
    }

    /* Badge Danh mục */
    .badge-cate {
        background-color: #f1f8f3;
        color: var(--main-green);
        border: 1px solid #c3e6cb;
        padding: 4px 10px;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.75rem;
    }

    /* Nút hành động (Sửa/Xóa) */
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
    .btn-edit { background-color: #e3f2fd; color: #1976d2; }
    .btn-edit:hover { background-color: #1976d2; color: white; }
    
    .btn-delete { background-color: #ffebee; color: #d32f2f; }
    .btn-delete:hover { background-color: #d32f2f; color: white; }

    .table-hover tbody tr:hover { background-color: #f8fff9; }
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
                                <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Products</p>
                                <h2 class="fw-bold m-0 text-success">Product Management</h2>
                                <p class="desc text-muted small">Quản lý kho hàng và giá cả</p>
                            </div>

                            <div class="d-flex gap-2">
                                <form action="adminproduct" method="GET" class="d-flex bg-white p-1 rounded border shadow-sm">
                                    <input type="text" name="keyword" class="form-control border-0 shadow-none" placeholder="Tìm tên sản phẩm..." value="${param.keyword}">
                                    <button type="submit" class="btn btn-success rounded"><i class="fas fa-search"></i></button>
                                </form>

                                <a href="addproduct" class="btn btn-success fw-bold shadow-sm d-flex align-items-center text-white text-decoration-none">
                                    <i class="fas fa-plus me-2"></i> Thêm Mới
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0 w-100 align-middle">
                                    <thead class="bg-light">
                                        <tr>
                                            <th class="ps-4 py-3">Ảnh</th>
                                            <th style="width: 30%">Tên Sản Phẩm</th>
                                            <th>Danh Mục</th>
                                            <th class="text-end">Giá Bán</th>
                                            <th class="text-center">Kho</th>
                                            <th class="text-center">Trạng Thái</th>
                                            <th class="text-center">Hành Động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty listProduct}">
                                            <tr><td colspan="7" class="text-center py-5 text-muted">Chưa có sản phẩm nào.</td></tr>
                                        </c:if>

                                        <c:forEach items="${listProduct}" var="p">
                                            <tr>
                                                <td class="ps-4">
                                                    <img src="Assets/images/${p.image}" class="product-img" alt="img" onerror="this.src='https://via.placeholder.com/50'">
                                                </td>
                                                <td>
                                                    <div class="fw-bold text-dark">${p.name}</div>
                                                    <div class="small text-muted">ID: ${p.product_id}</div>
                                                </td>
                                                <td>
                                                    <c:forEach items="${listCategory}" var="c">
                                                        <c:if test="${c.category_id == p.id_category}">
                                                            <span class="badge-cate">${c.category_name}</span>
                                                        </c:if>
                                                    </c:forEach>
                                                </td>
                                                <td class="text-end fw-bold text-success">
                                                    <fmt:formatNumber value="${p.price}" type="currency" currencySymbol="₫"/>
                                                </td>
                                                <td class="text-center">
                                                    <span class="badge ${p.quantity > 0 ? 'bg-primary-subtle text-primary' : 'bg-danger-subtle text-danger'} rounded-pill px-3">
                                                        ${p.quantity}
                                                    </span>
                                                </td>
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${p.status}">
                                                            <span class="badge bg-success border border-success">Hiện</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary border border-secondary">Ẩn</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-center">
                                                    <button class="btn-action btn-edit me-1" 
                                                            title="Sửa"
                                                            data-id="${p.product_id}"
                                                            data-name="${p.name}"
                                                            data-cate="${p.id_category}"
                                                            data-price="${p.price}"
                                                            data-qty="${p.quantity}"
                                                            data-image="${p.image}"
                                                            data-status="${p.status}"
                                                            onclick="openEditModal(this)">
                                                        <i class="fas fa-pen small"></i>
                                                    </button>

                                                    <form action="adminproduct" method="POST" style="display:inline;" onsubmit="return confirm('CẢNH BÁO: Bạn có chắc chắn muốn xóa sản phẩm [${p.name}]?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${p.product_id}">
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

    <div class="modal fade" id="productModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg">
                <form action="adminproduct" method="POST">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title fw-bold" id="modalTitle">CẬP NHẬT SẢN PHẨM</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body p-4">
                        <input type="hidden" name="action" id="formAction" value="update">
                        <input type="hidden" name="id" id="prodId" value="">

                        <div class="row g-3 mb-3">
                            <div class="col-md-8">
                                <label class="fw-bold mb-1">Tên Sản Phẩm</label>
                                <input type="text" class="form-control" name="name" id="inputName" required>
                            </div>
                            <div class="col-md-4">
                                <label class="fw-bold mb-1">Danh Mục</label>
                                <select class="form-select" name="categoryId" id="inputCate">
                                    <c:forEach items="${listCategory}" var="c">
                                        <option value="${c.category_id}">${c.category_name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-4">
                                <label class="fw-bold mb-1">Giá Bán (VNĐ)</label>
                                <input type="number" class="form-control" name="price" id="inputPrice" required min="0">
                            </div>
                            <div class="col-md-4">
                                <label class="fw-bold mb-1">Tồn Kho</label>
                                <input type="number" class="form-control" name="quantity" id="inputQty" required min="0">
                            </div>
                            <div class="col-md-4">
                                <label class="fw-bold mb-1">Ảnh (Tên file)</label>
                                <input type="text" class="form-control" name="image" id="inputImage">
                            </div>
                        </div>

                        <div class="form-check form-switch mt-3 ps-5">
                            <input class="form-check-input" type="checkbox" name="status" id="inputStatus" style="transform: scale(1.3);">
                            <label class="form-check-label ms-2 fw-bold text-success" for="inputStatus">Đang kinh doanh (Hiện)</label>
                        </div>
                    </div>

                    <div class="modal-footer bg-light border-0">
                        <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary px-4 fw-bold">Lưu Thay Đổi</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        var modalElement = document.getElementById('productModal');
        var myModal = new bootstrap.Modal(modalElement);

        // Hàm mở Modal để SỬA
        function openEditModal(btn) {
            // Lấy dữ liệu từ data-attribute
            document.getElementById('prodId').value = btn.getAttribute('data-id');
            document.getElementById('inputName').value = btn.getAttribute('data-name');
            document.getElementById('inputPrice').value = btn.getAttribute('data-price');
            document.getElementById('inputQty').value = btn.getAttribute('data-qty');
            document.getElementById('inputImage').value = btn.getAttribute('data-image');
            
            // Chọn danh mục
            document.getElementById('inputCate').value = btn.getAttribute('data-cate');
            
            // Set trạng thái checkbox
            var status = btn.getAttribute('data-status');
            document.getElementById('inputStatus').checked = (status === 'true');

            myModal.show();
        }
    </script>
</body>