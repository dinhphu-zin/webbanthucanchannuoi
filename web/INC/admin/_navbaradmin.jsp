<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* --- SIDEBAR STYLES --- */
    .main-menu {
        display: flex;
        flex-direction: column;
        gap: 5px;
        padding: 20px 15px;
        background-color: #ffffff;
        border-right: 1px solid #e3e6f0;
        min-height: 100vh;
        width: 100%; /* Đảm bảo full chiều rộng container */
    }

    /* Logo khu vực admin */
    .sidebar-brand {
        display: flex;
        align-items: center;
        justify-content: center;
        padding-bottom: 20px;
        margin-bottom: 20px;
        border-bottom: 1px dashed #e3e6f0;
        text-decoration: none;
    }
    .sidebar-brand-icon {
        font-size: 1.5rem;
        color: #28a745;
        margin-right: 10px;
    }
    .sidebar-brand-text {
        color: #333;
        font-weight: 800;
        font-size: 1.1rem;
        letter-spacing: 1px;
    }

    /* Label nhóm menu */
    .menu-label {
        font-size: 0.7rem;
        text-transform: uppercase;
        color: #adb5bd;
        font-weight: 700;
        margin-top: 15px;
        margin-bottom: 8px;
        padding-left: 15px;
        letter-spacing: 0.5px;
    }

    /* Link Menu */
    .nav-link {
        display: flex;
        align-items: center;
        padding: 12px 15px;
        color: #5a5c69;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.95rem;
        border-radius: 8px;
        transition: all 0.2s ease;
    }

    .nav-link i {
        margin-right: 12px;
        width: 20px;
        text-align: center;
        transition: 0.2s;
        color: #d1d3e2; /* Màu icon mặc định nhạt hơn chữ */
    }

    /* Hiệu ứng Hover */
    .nav-link:hover {
        background-color: #f8f9fa;
        color: #28a745;
        transform: translateX(3px);
    }
    .nav-link:hover i {
        color: #28a745;
    }

    /* Active State (Trang đang mở) */
    .nav-link.active {
        background-color: #e8f5e9; /* Nền xanh rất nhạt */
        color: #1e7e34;            /* Chữ xanh đậm */
        font-weight: 700;
        box-shadow: 0 2px 5px rgba(0,0,0,0.03);
    }
    .nav-link.active i {
        color: #28a745;            /* Icon xanh sáng */
    }
</style>

<nav class="main-menu">
    
    <a href="admin" class="sidebar-brand">
        <div class="sidebar-brand-icon rotate-n-15">
            <i class="fas fa-cubes"></i>
        </div>
        <div class="sidebar-brand-text">ADMIN</div>
    </a>

    <div class="menu-label">Admin</div>
    
    
    <a href="admin" class="nav-link" id="link-admin">
        <i class="fas fa-tachometer-alt"></i> 
        <span>Dashboard</span>
    </a>

    <a href="adminorder" class="nav-link" id="link-order">
        <i class="fas fa-shopping-cart"></i> 
        <span>Đơn Hàng (Orders)</span>
    </a>

    <a href="adminuser" class="nav-link" id="link-user">
        <i class="fas fa-users"></i> 
        <span>Khách Hàng</span>
    </a>

    <div class="menu-label">Sản Phẩm & Kho</div>

    <a href="adminproduct" class="nav-link" id="link-product">
        <i class="fas fa-box"></i> 
        <span>Sản Phẩm (Model Kits)</span>
    </a>
    
    <a href="admincategory" class="nav-link" id="link-cate">
        <i class="fas fa-layer-group"></i> 
        <span>Danh Mục (Category)</span>
    </a>

    <a href="adminvoucher" class="nav-link" id="link-voucher">
        <i class="fas fa-ticket-alt"></i> 
        <span>Mã Giảm Giá</span>
    </a>

    <div class="menu-label">Báo Cáo</div>

    <a href="#" class="nav-link">
        <i class="fas fa-chart-bar"></i> 
        <span>Thống Kê Doanh Thu</span>
    </a>
    
    <a href="#" class="nav-link">
        <i class="fas fa-cog"></i> 
        <span>Cài Đặt Hệ Thống</span>
    </a>
</nav>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        // Lấy đường dẫn hiện tại (ví dụ: /ShopMoHinh/adminproduct)
        var path = window.location.pathname;
        
        // Kiểm tra xem đường dẫn chứa từ khóa nào thì active menu đó
        if (path.includes("adminorder")) {
            document.getElementById("link-order").classList.add("active");
        } else if (path.includes("adminuser")) {
            document.getElementById("link-user").classList.add("active");
        } else if (path.includes("adminproduct") || path.includes("addproduct")) {
            document.getElementById("link-product").classList.add("active");
        } else if (path.includes("admincategory")) {
            document.getElementById("link-cate").classList.add("active");
        } else if (path.includes("adminvoucher")) {
            document.getElementById("link-voucher").classList.add("active");
        } else if (path.endsWith("admin") || path.endsWith("admin.jsp")) { // Trang chủ admin
            document.getElementById("link-admin").classList.add("active");
        }
    });
</script>