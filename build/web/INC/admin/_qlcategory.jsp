<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Category */
    :root {
        --main-green: #28a745;
    }

    /* Badge ID phong cách mã code */
    .id-badge {
        font-family: monospace;
        font-weight: bold;
        color: var(--main-green);
        background: #f1f8f3;
        padding: 6px 10px;
        border-radius: 6px;
        border: 1px dashed #c3e6cb;
    }

    /* Nút hành động (Sửa/Xóa) */
    .btn-action {
        width: 35px;
        height: 35px;
        border-radius: 8px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: none;
        transition: all 0.2s ease;
    }

    /* Nút sửa màu xanh dương nhạt */
    .btn-edit {
        background-color: #e3f2fd;
        color: #1976d2;
    }
    .btn-edit:hover {
        background-color: #1976d2;
        color: white;
        transform: translateY(-2px);
    }

    /* Nút xóa màu đỏ nhạt */
    .btn-delete {
        background-color: #ffebee;
        color: #d32f2f;
    }
    .btn-delete:hover {
        background-color: #d32f2f;
        color: white;
        transform: translateY(-2px);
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
                                <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Categories</p>
                                <h2 class="fw-bold m-0 text-success">Category Management</h2>
                                <p class="desc text-muted small">Phân loại sản phẩm hệ thống</p>
                            </div>

                            <div class="d-flex gap-2">
                                <form action="admincategory" method="GET" class="d-flex bg-white p-1 rounded border shadow-sm">
                                    <input type="text" name="keyword" class="form-control border-0 shadow-none" placeholder="Tìm danh mục..." value="${param.keyword}">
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
                                            <th class="ps-4 py-3" style="width: 15%;">Mã ID</th>
                                            <th style="width: 60%;">Tên Danh Mục</th>
                                            <th class="text-center" style="width: 25%;">Hành Động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty listCategories}">
                                            <tr><td colspan="3" class="text-center py-5 text-muted">Chưa có danh mục nào.</td></tr>
                                        </c:if>

                                        <c:forEach items="${listCategories}" var="c">
                                            <tr>
                                                <td class="ps-4">
                                                    <span class="id-badge">#${c.category_id}</span>
                                                </td>
                                                <td>
                                                    <span class="fw-bold text-dark fs-6">
                                                        <i class="fas fa-folder text-warning me-2"></i>${c.category_name}
                                                    </span>
                                                </td>
                                                <td class="text-center">
                                                    <button class="btn-action btn-edit me-2" 
                                                            title="Sửa tên"
                                                            data-id="${c.category_id}"
                                                            data-name="${c.category_name}"
                                                            onclick="openEditModal(this)">
                                                        <i class="fas fa-pen small"></i>
                                                    </button>

                                                    <form action="admincategory" method="POST" style="display:inline;" onsubmit="return confirm('CẢNH BÁO: Xóa danh mục [${c.category_name}] có thể gây lỗi hiển thị cho các sản phẩm thuộc danh mục này.\n\nBạn có chắc chắn muốn xóa?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${c.category_id}">
                                                        <button type="submit" class="btn-action btn-delete" title="Xóa danh mục">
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

    <div class="modal fade" id="categoryModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg">
                <form action="admincategory" method="POST">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title fw-bold" id="modalTitle">THÊM DANH MỤC MỚI</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body p-4">
                        <input type="hidden" name="action" id="formAction" value="add">
                        <input type="hidden" name="id" id="cateId" value="0">

                        <div class="mb-3">
                            <label class="fw-bold mb-2">Tên Danh Mục</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light text-success"><i class="fas fa-layer-group"></i></span>
                                <input type="text" class="form-control form-control-lg" name="name" id="inputName" required placeholder="Ví dụ: thức ăn hạt..." autocomplete="off">
                            </div>
                            <div class="form-text mt-2">Tên danh mục nên ngắn gọn và rõ nghĩa.</div>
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
        // Khai báo Modal
        var myModalEl = document.getElementById('categoryModal');
        var myModal = new bootstrap.Modal(myModalEl);

        // 1. Mở Modal Thêm
        function openAddModal() {
            document.getElementById('modalTitle').innerText = 'THÊM DANH MỤC MỚI';
            document.getElementById('formAction').value = 'add';
            document.getElementById('cateId').value = '0';
            document.getElementById('inputName').value = '';

            // Tự động focus vào ô nhập liệu
            setTimeout(function () {
                document.getElementById('inputName').focus();
            }, 500);

            myModal.show();
        }

        // 2. Mở Modal Sửa
        function openEditModal(btn) {
            document.getElementById('modalTitle').innerText = 'CẬP NHẬT DANH MỤC';
            document.getElementById('formAction').value = 'update';

            // Lấy dữ liệu từ nút bấm
            document.getElementById('cateId').value = btn.getAttribute('data-id');
            document.getElementById('inputName').value = btn.getAttribute('data-name');

            myModal.show();
        }
    </script>
</body>