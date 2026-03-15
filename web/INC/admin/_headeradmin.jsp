<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    /* --- TOPBAR STYLES --- */
    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 30px;
        height: 70px;
        background-color: white;
        border-bottom: 1px solid #e3e6f0;
        box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        position: sticky;
        top: 0;
        z-index: 1000;
        width: 100%;
    }

    /* Phần bên trái: Tiêu đề hoặc Ngày tháng */
    .header-left .current-date {
        font-weight: 600;
        color: #555;
        font-size: 0.95rem;
    }
    .header-left i {
        color: #28a745;
        margin-right: 8px;
    }

    /* Khu vực bên phải */
    .topbar-right {
        display: flex;
        align-items: center;
        gap: 20px;
    }

    /* Chuông thông báo */
    .bell-badge {
        position: relative;
        cursor: pointer;
        color: #b0b3b8;
        transition: 0.2s;
        font-size: 1.2rem;
    }
    .bell-badge:hover { color: #28a745; transform: scale(1.1); }
    .bell-badge::after {
        content: '';
        position: absolute;
        top: 0;
        right: -2px;
        width: 8px;
        height: 8px;
        background-color: #dc3545; /* Chấm đỏ */
        border-radius: 50%;
        border: 1px solid white;
    }

    /* Vạch ngăn cách dọc */
    .divider-vertical {
        height: 30px;
        width: 1px;
        background-color: #e3e6f0;
    }

    /* Admin Info */
    .admin-profile {
        display: flex;
        align-items: center;
        gap: 12px;
    }
    .admin-avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        border: 2px solid #e8f5e9;
        padding: 2px;
        object-fit: cover;
    }
    .admin-info {
        display: flex;
        flex-direction: column;
        line-height: 1.2;
        text-align: right;
    }
    .admin-name {
        font-size: 0.9rem;
        font-weight: 700;
        color: #333;
    }
    .admin-role {
        font-size: 0.75rem;
        color: #28a745; /* Màu xanh */
        font-weight: 600;
    }

    /* Nút Logout */
    .logout-btn {
        background: none;
        border: 1px solid #fee2e2;
        background-color: #fff5f5;
        border-radius: 8px;
        padding: 8px 12px;
        color: #dc3545;
        font-size: 0.85rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 8px;
        cursor: pointer;
        transition: all 0.2s ease;
        text-decoration: none; /* Vì có thể là thẻ a */
    }
    .logout-btn:hover {
        background-color: #dc3545;
        color: white;
        border-color: #dc3545;
        box-shadow: 0 2px 5px rgba(220, 53, 69, 0.3);
    }
</style>

<header class="topbar">
    
    <div class="header-left d-flex align-items-center">
        <i class="far fa-calendar-alt fa-lg"></i>
        <span class="current-date">
            <jsp:useBean id="now" class="java.util.Date" />
            <fmt:formatDate value="${now}" pattern="EEEE, dd/MM/yyyy" />
        </span>
    </div>

    <div class="topbar-right">
        
        <div class="bell-badge" title="Thông báo mới">
            <i class="fas fa-bell"></i>
        </div>

        <div class="divider-vertical"></div>

        <div class="admin-profile">
            <div class="admin-info d-none d-md-flex"> <span class="admin-name">${sessionScope.admin.fullName != null ? sessionScope.admin.fullName : 'Quản trị viên'}</span>
                <span class="admin-role">Admin</span>
            </div>
            <img src="https://github.com/shadcn.png" class="admin-avatar" alt="Admin Avatar" />
        </div>

        <form action="logout" class="m-0">
            <button type="submit" class="logout-btn" title="Đăng xuất">
                <i class="fas fa-sign-out-alt"></i>
            </button>
        </form>
    </div>
</header>