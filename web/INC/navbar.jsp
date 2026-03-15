<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* Phạm vi riêng cho Navbar (Namespace: nc-) */
    .nc-wrapper {
        --nc-primary: #2e7d32;       /* Màu xanh chính */
        --nc-primary-dark: #1b5e20;  /* Xanh đậm */
        --nc-accent: #a2e379;        /* Xanh nõn chuối nền nav */
        --nc-text-light: #ffffff;
        --nc-hover-text: #ffe082;    /* Vàng nhạt khi hover */
        --nc-danger: #dc2626;        /* Màu đỏ thông báo */
        font-family: system-ui, -apple-system, sans-serif;
    }

    /* 1. TOP BAR (Dòng trên cùng) */
    .nc-topbar {
        background-color: var(--nc-primary);
        color: var(--nc-text-light);
        font-size: 13px;
        padding: 6px 0;
        font-weight: 500;
    }

    .nc-topbar a {
        color: var(--nc-text-light);
        text-decoration: none;
        margin-left: 20px;
        transition: opacity 0.2s;
    }

    .nc-topbar a:hover {
        color: var(--nc-hover-text);
    }

    /* 2. MAIN NAVBAR */
    .nc-navbar {
        background-color: var(--nc-accent) !important;
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        padding: 10px 0;
    }

    /* Logo Styling */
    .nc-brand-img {
        height: 45px; /* Điều chỉnh kích thước logo */
        transition: transform 0.3s ease;
    }
    .nc-brand-img:hover {
        transform: scale(1.05);
    }

    /* 3. SEARCH BOX */
    .nc-search-group {
        width: 100%;
        max-width: 500px;
        display: flex;
        border-radius: 4px;
        overflow: hidden;
        border: 1px solid rgba(0,0,0,0.1);
    }
    
    .nc-search-input {
        border: none;
        padding: 10px 15px;
        width: 100%;
    }
    .nc-search-input:focus {
        outline: none;
        box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
    }

    .nc-search-btn {
        background-color: var(--nc-primary);
        color: white;
        border: none;
        padding: 0 20px;
        transition: background 0.3s;
    }
    .nc-search-btn:hover {
        background-color: var(--nc-primary-dark);
        color: white;
    }

    /* 4. MENU LINKS */
    .nc-nav-link {
        color: var(--nc-primary-dark) !important;
        font-weight: 600;
        font-size: 15px;
        padding: 8px 16px !important;
        transition: color 0.2s;
    }
    
    .nc-nav-link:hover {
        color: #000 !important;
    }

    /* Dropdown Custom */
    .nc-dropdown-menu {
        border: none;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        border-radius: 8px;
        margin-top: 10px;
    }
    .nc-dropdown-item {
        padding: 10px 20px;
        font-size: 14px;
        color: #333;
    }
    .nc-dropdown-item:hover {
        background-color: #f0fdf4; /* Xanh rất nhạt */
        color: var(--nc-primary);
    }

    /* 5. CART BUTTON */
    .nc-cart-wrapper {
        position: relative;
        display: inline-block;
        margin-left: 15px;
        text-decoration: none;
    }

    .nc-cart-img {
        width: 40px; 
        height: auto;
        vertical-align: middle;
    }

    .nc-cart-badge {
        position: absolute;
        top: -5px;
        right: -8px;
        background-color: var(--nc-danger);
        color: white;
        font-size: 11px;
        font-weight: bold;
        height: 18px;
        min-width: 18px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        border: 2px solid white;
    }
</style>

<div class="nc-wrapper">
    
    <div class="nc-topbar">
        <div class="container d-flex justify-content-between align-items-center">
            <div>
                <i class="fas fa-phone-alt me-1"></i> Hotline: <b>0123 456 789</b>
            </div>

            <div>
                <c:if test="${user == null}">
                    <a href="login"><i class="fas fa-sign-in-alt me-1"></i> Đăng nhập</a>
                    <a href="register"><i class="fas fa-user-plus me-1"></i> Đăng ký</a>
                </c:if>

                <c:if test="${user != null}">
                    <span class="me-2">Xin chào, <b>${user.name}</b></span>
                    <a href="profile"><i class="fas fa-user-circle me-1"></i> Hồ sơ</a>
                    <a href="logout"><i class="fas fa-sign-out-alt me-1"></i> Thoát</a>
                </c:if>
            </div>
        </div>
    </div>
   

    <nav class="navbar navbar-expand-lg nc-navbar sticky-top">
        <div class="container">
            
            <a class="navbar-brand p-0" onclick="history.back()">
                <img src="Assets/icon/phulg.png" alt="Logo" class="nc-brand-img"/>
            </a>

            <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#ncNavContent">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="ncNavContent">
                
                <form action="search" method="get" class="mx-auto my-3 my-lg-0">
                    <div class="nc-search-group">
                        <input type="text" name="q" class="nc-search-input" placeholder="Tìm kiếm sản phẩm...">
                        <button type="submit" class="nc-search-btn">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                </form>

                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item">
                        <a class="nav-link nc-nav-link" href="home">Trang chủ</a>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle nc-nav-link" href="#" data-bs-toggle="dropdown">
                            Sản phẩm
                        </a>
                        <ul class="dropdown-menu nc-dropdown-menu">
                            <c:forEach items="${listCategory}" var="c">
                                <li>
                                    <a class="dropdown-item nc-dropdown-item" href="home?id_category=${c.category_id}">
                                        <i class="fas fa-caret-right me-2 text-success"></i> ${c.category_name}
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link nc-nav-link" href="${pageContext.request.contextPath}/views/lienhe.jsp">Liên hệ</a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/my-orders" class="nav-link nc-nav-link">Đơn Hàng</a>
                    </li>

                    <li class="nav-item ps-lg-3">
                        <a href="cart" class="nc-cart-wrapper" title="Giỏ hàng">
                            <img src="Assets/icon/cart.png" alt="Cart" class="nc-cart-img"/>
                            
                            <c:if test="${cartItems != null && cartItems.size() > 0}">
                                <span class="nc-cart-badge">${cartItems.size()}</span>
                            </c:if>
                            <c:if test="${cartItems == null || cartItems.size() == 0}">
                                <span class="nc-cart-badge">0</span>
                            </c:if>
                        </a>
                    </li>
                </ul>

            </div>
        </div>
    </nav>
</div>