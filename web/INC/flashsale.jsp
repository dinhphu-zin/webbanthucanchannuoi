<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<style>
    /* --- GIỮ NGUYÊN CSS CŨ CỦA BẠN --- */
    .flash-sale-section {
        background: linear-gradient(135deg, #001f3f 0%, #00509d 100%);
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 31, 63, 0.2);
        position: relative;
        overflow: hidden; /* Quan trọng để che phần tử tràn */
    }
    
    .flash-sale-section::before {
        content: "";
        position: absolute;
        top: -50px; right: -50px; width: 150px; height: 150px;
        background: rgba(255,255,255,0.1); border-radius: 50%;
    }

    .flash-card {
        background: #fff;
        border-radius: 12px;
        transition: all 0.3s ease;
        padding: 8px !important;
        height: 100%;
        border: 2px solid transparent;
        /* Quan trọng: Đảm bảo card không bị co lại trong flex container */
        width: 100%; 
    }

    .flash-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        border-color: #ffd700;
    }

    .flash-img-container {
        position: relative;
        width: 100%;
        height: 160px;
        overflow: hidden;
        border-radius: 8px;
        background: #f8f9fa;
    }

    .flash-img {
        width: 100%; height: 100%; object-fit: contain; transition: 0.5s;
    }
    .flash-card:hover .flash-img { transform: scale(1.1); }

    .badge-love {
        position: absolute; top: 8px; left: 8px;
        background: #ff3d3d; color: #fff; font-size: 0.65rem;
        font-weight: 800; text-transform: uppercase; padding: 3px 8px;
        border-radius: 4px; z-index: 5;
        box-shadow: 0 2px 5px rgba(255, 61, 61, 0.4);
    }

    .flash-name {
        font-size: 0.9rem; font-weight: 600; color: #333;
        display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;
        overflow: hidden; height: 40px; margin-top: 8px;
    }

    .flash-price { color: #dc3545; font-weight: 800; font-size: 1rem; }

    .btn-flash-buy {
        background-color: #00509d; color: white; font-size: 0.8rem;
        font-weight: 600; border: none; border-radius: 6px; padding: 6px; transition: 0.2s;
    }
    .btn-flash-buy:hover { background-color: #003366; color: white; }

    /* --- CSS MỚI CHO CUỘN NGANG --- */
    
    /* Container chứa danh sách sản phẩm */
    .flash-scroll-wrapper {
        position: relative;
        padding: 0 10px; /* Tạo khoảng trống 2 bên */
    }

    .flash-list {
        display: flex;
        gap: 15px; /* Khoảng cách giữa các card */
        overflow-x: auto; /* Cho phép cuộn ngang */
        scroll-behavior: smooth; /* Cuộn mượt mà */
        padding-bottom: 10px; /* Tránh bóng đổ bị cắt */
        
        /* Ẩn thanh cuộn (Scrollbar) */
        -ms-overflow-style: none;  /* IE and Edge */
        scrollbar-width: none;  /* Firefox */
    }
    .flash-list::-webkit-scrollbar {
        display: none; /* Chrome, Safari, Opera */
    }

    /* Định dạng từng item trong danh sách cuộn */
    .flash-item {
        flex: 0 0 190px; /* QUAN TRỌNG: Chiều rộng cố định cho mỗi card, không co giãn */
        max-width: 190px;
    }
    
    /* Responsive: Trên mobile cho card nhỏ hơn chút */
    @media (max-width: 768px) {
        .flash-item {
            flex: 0 0 160px;
            max-width: 160px;
        }
        .flash-img-container {
            height: 130px;
        }
    }

    /* Nút điều hướng (Prev/Next) */
    .scroll-btn {
        position: absolute;
        top: 50%;
        transform: translateY(-50%);
        width: 40px;
        height: 40px;
        background: #fff;
        border-radius: 50%;
        border: none;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        color: #00509d;
        font-size: 1.2rem;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        z-index: 10;
        transition: all 0.3s;
        opacity: 0.8;
    }
    .scroll-btn:hover {
        background: #ffd700;
        color: #001f3f;
        opacity: 1;
        transform: translateY(-50%) scale(1.1);
    }
    .scroll-btn.prev { left: -10px; }
    .scroll-btn.next { right: -10px; }

</style>

<div class="container-xxl py-5">
    <div class="container">
        <div class="flash-sale-section p-4">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div class="d-flex align-items-center gap-2">
                    <h3 class="fw-bold text-white m-0 text-uppercase fst-italic">
                        <i class="fas fa-bolt text-warning me-2"></i>Flash Sale
                    </h3>
                    <div class="d-none d-md-flex gap-1 ms-3">
                        <span class="badge bg-white text-dark">02</span> :
                        <span class="badge bg-white text-dark">15</span> :
                        <span class="badge bg-white text-dark">48</span>
                    </div>
                </div>

                <span class="badge bg-warning text-dark fs-6 px-3 py-2 rounded-pill fw-bold shadow-sm">
                    <i class="fas fa-tag me-1"></i> Dưới 170K
                </span>
            </div>

            <div class="flash-scroll-wrapper">
                <button class="scroll-btn prev" id="slideLeftBtn"><i class="fas fa-chevron-left"></i></button>
                <button class="scroll-btn next" id="slideRightBtn"><i class="fas fa-chevron-right"></i></button>

                <div class="flash-list" id="flashSaleList">
                    <c:forEach items="${listProduct}" var="p">
                        <c:if test="${p.price <= 170000 && p.status}">
                            <div class="flash-item"> 
                                <div class="flash-card shadow-sm">
                                    <div class="flash-img-container">
                                        <span class="badge-love">GIẢM SỐC</span>
                                        
                                       <a href="chitietsanpham?id_category=${p.getId_category()}&id_product=${p.product_id}">
                                           <img src="Assets/images/${p.image}" class="flash-img" alt="${p.name}" 
                                                 onerror="this.src='https://via.placeholder.com/150'">
                                        </a>
                                    </div>
                                    <div class="text-center">
                                       <a href=chitietsanpham?id_category=${p.getId_category()}&id_product=${p.product_id}" class="text-decoration-none">
                                            <div class="flash-name" title="${p.name}">${p.name}</div>
                                        </a>
                                        <p class="mb-2 flash-price">
                                            <fmt:formatNumber value="${p.price}" type="currency" currencySymbol="₫"/>
                                        </p>
                                       <a href="chitietsanpham?id_category=${p.getId_category()}&id_product=${p.product_id}" class="btn btn-flash-buy w-100">
                                            <i class="fas fa-cart-plus me-1"></i> Xem Ngay
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>      
            </div>

        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const container = document.getElementById('flashSaleList');
        const btnLeft = document.getElementById('slideLeftBtn');
        const btnRight = document.getElementById('slideRightBtn');

        // Khoảng cách cuộn mỗi lần bấm (tương đương chiều rộng 1 card + gap)
        const scrollAmount = 220; 

        btnLeft.onclick = function () {
            container.scrollLeft -= scrollAmount;
        };

        btnRight.onclick = function () {
            container.scrollLeft += scrollAmount;
        };
        
        // (Tuỳ chọn) Ẩn nút nếu không cần cuộn (ít sản phẩm)
        if(container.scrollWidth <= container.clientWidth) {
             btnLeft.style.display = 'none';
             btnRight.style.display = 'none';
        }
    });
</script>