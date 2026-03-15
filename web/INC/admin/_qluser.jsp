<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang User */
    :root {
        --main-green: #28a745;
    }

    /* Tạo Avatar hình tròn từ chữ cái đầu */
    .avatar-circle {
        width: 45px;
        height: 45px;
        background-color: #e8f5e9; /* Nền xanh nhạt */
        color: var(--main-green);   /* Chữ xanh đậm */
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
        font-size: 1.2rem;
        text-transform: uppercase;
        border: 2px solid #fff;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }

    /* Nút xóa mềm mại */
    .btn-delete {
        width: 35px;
        height: 35px;
        border-radius: 8px;
        border: 1px solid #fee2e2;
        background-color: #fff5f5;
        color: #ef4444; /* Màu đỏ */
        display: inline-flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s ease;
        cursor: pointer;
    }
    .btn-delete:hover {
        background-color: #ef4444;
        color: white;
        border-color: #ef4444;
        transform: scale(1.05);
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
                                <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Users</p>
                                <h2 class="fw-bold m-0 text-success">Customer Management</h2>
                                <p class="desc text-muted small">Quản lý thông tin khách hàng</p>
                            </div>

                            <form action="adminuser" method="GET" class="d-flex bg-white p-1 rounded border shadow-sm">
                                <input type="text" name="keyword" class="form-control border-0 shadow-none" placeholder="Tìm tên, email..." value="${keyword}" style="min-width: 250px;">
                                <button type="submit" class="btn btn-success rounded px-3"><i class="fas fa-search"></i></button>
                            </form>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0 w-100 align-middle">
                                    <thead class="bg-light">
                                        <tr>
                                            <th class="ps-4 py-3" style="width: 5%;">ID</th>
                                            <th style="width: 10%;">Avatar</th>
                                            <th style="width: 25%;">Thông tin tài khoản</th>
                                            <th style="width: 30%;">Liên hệ</th>
                                            <th class="text-center" style="width: 10%;">Hành động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty listUsers}">
                                            <tr><td colspan="5" class="text-center py-4 text-muted">Không tìm thấy khách hàng nào.</td></tr>
                                        </c:if>

                                        <c:forEach items="${listUsers}" var="u">
                                            <tr>
                                                <td class="ps-4 fw-bold text-secondary">#${u.id}</td>
                                                <td>
                                                    <div class="avatar-circle">
                                                        ${u.name.substring(0, 1).toUpperCase()}
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex flex-column">
                                                        <span class="fw-bold text-dark">${u.name}</span>
                                                        <span class="small text-muted">Khách hàng thành viên</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex flex-column">
                                                        <span class="mb-1"><i class="fas fa-envelope text-success me-2" style="width:16px;"></i>${u.email}</span>
                                                        <span class="small text-muted"><i class="fas fa-phone me-2" style="width:16px;"></i>${u.phone}</span>
                                                    </div>
                                                </td>

                                                <td class="text-center">
                                                    <form action="adminuser" method="POST" onsubmit="return confirm('CẢNH BÁO QUAN TRỌNG:\n\nXóa tài khoản [${u.name}] sẽ xóa toàn bộ lịch sử đơn hàng liên quan.\n\nBạn có chắc chắn muốn tiếp tục?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${u.id}">
                                                        <button type="submit" class="btn-delete shadow-sm" title="Xóa khách hàng này" data-bs-toggle="tooltip">
                                                            <i class="fas fa-trash-alt"></i>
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
</body>