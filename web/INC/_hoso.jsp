<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Inter', sans-serif;
        background-color: #f3f4f6; /* Màu nền xám nhẹ cho toàn trang */
    }

    /* Card Profile Styles */
    .profile-card {
        border: none;
        border-radius: 20px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        overflow: hidden;
        background: #fff;
    }

    .profile-header {
        /* Đổi sang màu Xanh để hợp với Navbar của bạn */
        background: linear-gradient(135deg, #42d392 0%, #647dee 100%);
        height: 180px;
        position: relative;
    }

    .profile-avatar-wrapper {
        position: absolute;
        bottom: -60px;
        left: 50%;
        transform: translateX(-50%);
        width: 140px;
        height: 140px;
        border-radius: 50%;
        border: 5px solid #fff;
        background: #fff;
        box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        overflow: hidden;
        group: hover;
    }

    .profile-avatar-img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.3s ease;
    }

    /* Hiệu ứng hover vào avatar */
    .avatar-overlay {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.4);
        display: flex;
        align-items: center;
        justify-content: center;
        opacity: 0;
        transition: opacity 0.3s ease;
        cursor: pointer;
    }
    .profile-avatar-wrapper:hover .avatar-overlay {
        opacity: 1;
    }

    /* Form Styles */
    .form-label {
        font-weight: 600;
        font-size: 0.85rem;
        color: #6b7280;
        margin-bottom: 0.5rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .custom-input-group {
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        overflow: hidden;
        transition: all 0.3s ease;
        background: #f9fafb;
    }

    .custom-input-group:focus-within {
        background: #fff;
        border-color: #647dee; /* Màu focus */
        box-shadow: 0 0 0 4px rgba(100, 125, 238, 0.1);
    }

    .input-group-text {
        background: transparent;
        border: none;
        color: #9ca3af;
        padding-left: 15px;
    }

    .form-control {
        border: none;
        background: transparent;
        padding: 12px 15px;
        font-weight: 500;
        color: #1f2937;
    }
    
    .form-control:focus {
        background: transparent;
        box-shadow: none;
    }

    .form-control[readonly] {
        background-color: transparent;
        color: #6b7280;
    }

    /* Buttons */
    .btn-update {
        background: linear-gradient(135deg, #42d392 0%, #647dee 100%);
        border: none;
        color: white;
        font-weight: 600;
        padding: 12px 30px;
        border-radius: 50px;
        transition: all 0.3s ease;
    }

    .btn-update:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(100, 125, 238, 0.3);
        color: white;
    }
    
    .badge-custom {
        background: #ecfdf5;
        color: #059669;
        border: 1px solid #d1fae5;
    }

</style>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">

            <div class="profile-card">
                <div class="profile-header">
                    <div class="profile-avatar-wrapper">
                        <img src="https://github.com/shadcn.png" class="profile-avatar-img" alt="User Avatar">
                        <label for="avatarUpload" class="avatar-overlay">
                            <i class="fas fa-camera text-white fs-4"></i>
                        </label>
                        <input type="file" id="avatarUpload" style="display: none;">
                    </div>
                </div>

                <div class="card-body px-4 px-md-5 pb-5" style="margin-top: 50px;">
                    <div class="text-center mb-5">
                        <h3 class="fw-bold text-dark mb-2">${profile.name}</h3>
                        <span class="badge badge-custom px-3 py-2 rounded-pill">
                            <i class="fas fa-crown me-1"></i> Khách hàng thân thiết
                        </span>
                    </div>

                    <form action="profile" method="post">
                        <input type="hidden" name="action" value="update">

                        <div class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label">Họ và tên</label>
                                <div class="input-group custom-input-group">
                                    <span class="input-group-text"><i class="far fa-user"></i></span>
                                    <input type="text" class="form-control" name="name" value="${profile.name}" placeholder="Nhập họ tên">
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Số điện thoại</label>
                                <div class="input-group custom-input-group">
                                    <span class="input-group-text"><i class="fas fa-phone-alt"></i></span>
                                    <input type="number" class="form-control" name="phone" value="${profile.phone}" readonly>
                                    <span class="input-group-text text-success"><i class="fas fa-check-circle small"></i></span>
                                </div>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Địa chỉ Email</label>
                                <div class="input-group custom-input-group">
                                    <span class="input-group-text"><i class="far fa-envelope"></i></span>
                                    <input type="email" class="form-control" name="email" value="${profile.email}" readonly>
                                    <span class="input-group-text text-success"><i class="fas fa-check-circle small"></i></span>
                                </div>
                            </div>
                        </div>

                        <div class="my-4 border-top"></div>

                        <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-4 p-3 rounded-3 bg-light">
                            <div class="mb-3 mb-md-0">
                                <h6 class="fw-bold mb-1 text-dark"><i class="fas fa-shield-alt me-2 text-primary"></i>Bảo mật tài khoản</h6>
                                <small class="text-muted">Cập nhật mật khẩu thường xuyên để bảo vệ tài khoản.</small>
                            </div>
                            <button type="button" class="btn btn-white border shadow-sm px-4 fw-bold text-dark" data-bs-toggle="modal" data-bs-target="#changePassModal">
                                Đổi Mật Khẩu
                            </button>
                        </div>

                        <div class="d-flex justify-content-between align-items-center mt-4">
                            <button type="button" class="btn btn-link text-muted text-decoration-none small" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                <i class="fas fa-trash-alt me-1"></i> Xóa tài khoản
                            </button>
                            <button type="submit" class="btn btn-update shadow-lg">
                                <i class="fas fa-save me-2"></i> LƯU THAY ĐỔI
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="changePassModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold ms-2">Đổi Mật Khẩu</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="profile" method="POST">
                <input type="hidden" name="action" value="changePassword">
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label">Mật khẩu hiện tại</label>
                        <input type="password" class="form-control bg-light border-0 py-2 rounded-3" name="currentPass" required placeholder="••••••">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mật khẩu mới</label>
                        <input type="password" class="form-control bg-light border-0 py-2 rounded-3" name="newPass" required placeholder="Nhập mật khẩu mới">
                    </div>
                    <div>
                        <label class="form-label">Xác nhận mật khẩu mới</label>
                        <input type="password" class="form-control bg-light border-0 py-2 rounded-3" name="confirmPass" required placeholder="Xác nhận mật khẩu mới">
                    </div>
                </div>
                <div class="modal-footer border-0 pt-0 px-4 pb-4">
                    <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn btn-dark rounded-pill px-4">Cập Nhật</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content border-0 shadow rounded-4 overflow-hidden">
            <div class="modal-body p-4 text-center">
                <div class="mb-3 text-danger">
                    <i class="fas fa-exclamation-circle fa-3x"></i>
                </div>
                <h5 class="fw-bold mb-2">Bạn chắc chắn chứ?</h5>
                <p class="text-muted small mb-4">Hành động này sẽ xóa vĩnh viễn tài khoản của bạn và không thể khôi phục.</p>
                <div class="d-grid gap-2">
                    <form action="profile" method="POST" class="d-grid">
                        <input type="hidden" name="action" value="delete">
                        <button type="submit" class="btn btn-danger fw-bold rounded-pill">Xác nhận xóa</button>
                    </form>
                    <button type="button" class="btn btn-light rounded-pill" data-bs-dismiss="modal">Không, giữ lại</button>
                </div>
            </div>
        </div>
    </div>
</div>