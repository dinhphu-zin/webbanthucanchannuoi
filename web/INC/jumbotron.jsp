<%@page contentType="text/html" pageEncoding="UTF-8"%>

<style>
    /* --- Tông màu chủ đạo: Xanh lá nông nghiệp --- */
    :root {
        --agri-green: #198754; /* Màu xanh lá đậm */
        --agri-dark: #0f5132;
        --agri-yellow: #ffc107; /* Màu vàng của lúa/ngô */
    }

    .text-agri { color: var(--agri-green) !important; }
    .bg-agri { background-color: var(--agri-green) !important; }
    .btn-agri {
        background-color: var(--agri-green);
        color: white;
        border: none;
        transition: 0.3s;
    }
    .btn-agri:hover { background-color: var(--agri-dark); color: #fff; }

    /* --- Cấu trúc Slider (Quan trọng) --- */
    .hero-slider-wrap {
        position: relative;
        overflow: hidden;
        border-radius: 12px;
        background: #fff;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }

    /* Track chứa các slide: Xếp hàng ngang, không xuống dòng */
    .hero-slider-track {
        display: flex;
        flex-wrap: nowrap; /* Bắt buộc không xuống dòng */
        overflow-x: auto;
        scroll-behavior: smooth;
        -ms-overflow-style: none;
        scrollbar-width: none;
        scroll-snap-type: x mandatory; /* Tự động bắt dính vào slide */
    }
    .hero-slider-track::-webkit-scrollbar { display: none; }

    /* Từng Slide: Phải rộng đúng 100% khung chứa */
    .hero-slide-item {
        min-width: 100%;
        width: 100%;
        scroll-snap-align: start;
        flex: 0 0 100%;
    }

    /* Ảnh trong slider */
    .slider-img-obj {
        width: 100%;
        height: 100%;
        min-height: 350px;
        object-fit: cover;
        border-radius: 12px;
    }

    /* Nút điều hướng */
    .hero-btn {
        position: absolute;
        top: 50%;
        transform: translateY(-50%);
        width: 45px;
        height: 45px;
        background: rgba(255, 255, 255, 0.8);
        color: var(--agri-dark);
        border-radius: 50%;
        border: none;
        z-index: 10;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 2px 10px rgba(0,0,0,0.2);
    }
    .hero-btn:hover { background: var(--agri-green); color: white; }
    .hero-prev { left: 20px; }
    .hero-next { right: 20px; }
</style>
<div class="container-fluid bg-light px-0 py-4">
    <div class="container">
        <div class="row g-3"> <div class="col-lg-9">
                <div class="hero-slider-wrap">
                    <button class="hero-btn hero-prev" onclick="moveHeroSlide(-1)">
                        <i class="fas fa-chevron-left"></i>
                    </button>
                    <button class="hero-btn hero-next" onclick="moveHeroSlide(1)">
                        <i class="fas fa-chevron-right"></i>
                    </button>

                    <div class="hero-slider-track" id="heroSliderTrack">
                        
                        <div class="hero-slide-item">
                            <div class="row g-0 align-items-center">
                                <div class="col-md-6 p-5">
                                    <h4 class="text-uppercase fw-bold mb-3 text-warning">Khuyến mãi hè</h4>
                                    <h1 class="display-5 fw-bold mb-4 text-agri">Cám Heo Siêu Tăng Trọng</h1>
                                    <p class="text-muted mb-4 fs-5">
                                        <i class="fas fa-check text-success me-2"></i>Bổ sung đạm cao cấp<br>
                                        <i class="fas fa-check text-success me-2"></i>Heo hồng da, mượt lông
                                    </p>
                                    <a href="#" class="btn btn-agri rounded-pill py-3 px-5 fw-bold">
                                        Xem Chi Tiết <i class="fas fa-arrow-right ms-2"></i>
                                    </a>
                                </div>
                                <div class="col-md-6 h-100 p-2">
                                    <img src="https://images.unsplash.com/photo-1604848698030-c434ba08ece1?q=80&w=1000&auto=format&fit=crop" 
                                         class="slider-img-obj" alt="Cám heo">
                                </div>
                            </div>
                        </div>

                        <div class="hero-slide-item">
                            <div class="row g-0 align-items-center">
                                <div class="col-md-6 p-5">
                                    <h4 class="text-uppercase fw-bold mb-3 text-warning">Sản phẩm mới</h4>
                                    <h1 class="display-5 fw-bold mb-4 text-agri">Hỗn Hợp Cho Gà Đẻ</h1>
                                    <p class="text-muted mb-4 fs-5">
                                        <i class="fas fa-egg text-warning me-2"></i>Tỷ lệ đẻ trứng > 90%<br>
                                        <i class="fas fa-check text-success me-2"></i>Vỏ trứng dày, lòng đỏ to
                                    </p>
                                    <a href="#" class="btn btn-agri rounded-pill py-3 px-5 fw-bold">
                                        Mua Ngay
                                    </a>
                                </div>
                                <div class="col-md-6 h-100 p-2">
                                    <img src="https://images.unsplash.com/photo-1548550023-2bdb3c5beed7?q=80&w=1000&auto=format&fit=crop" 
                                         class="slider-img-obj" alt="Cám gà">
                                </div>
                            </div>
                        </div>

                        <div class="hero-slide-item">
                            <div class="row g-0 align-items-center">
                                <div class="col-md-6 p-5">
                                    <h4 class="text-uppercase fw-bold mb-3 text-warning">Đối tác tin cậy</h4>
                                    <h1 class="display-5 fw-bold mb-4 text-agri">Thức Ăn Thủy Sản</h1>
                                    <p class="text-muted mb-4 fs-5">
                                        Dinh dưỡng tối ưu cho Tôm & Cá.<br>
                                        Giảm hệ số FCR, tăng lợi nhuận.
                                    </p>
                                    <a href="#" class="btn btn-agri rounded-pill py-3 px-5 fw-bold">
                                        Liên Hệ
                                    </a>
                                </div>
                                <div class="col-md-6 h-100 p-2">
                                    <img src="https://images.unsplash.com/photo-1516211697506-8360dbcfe9a4?q=80&w=1000&auto=format&fit=crop" 
                                         class="slider-img-obj" alt="Thủy sản">
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <div class="col-lg-3 d-none d-lg-block">
                <div class="position-relative h-100 rounded-3 overflow-hidden shadow-sm" style="min-height: 400px;">
                    <img src="https://images.unsplash.com/photo-1500382017468-9049fed747ef?q=80&w=1000&auto=format&fit=crop" 
                         class="w-100 h-100" style="object-fit: cover;" alt="Banner phụ">
                    
                    <div class="position-absolute top-0 start-0 w-100 h-100 d-flex flex-column justify-content-center p-4" 
                         style="background: rgba(0,0,0,0.4);">
                        <h3 class="text-white fw-bold mb-3">Đăng ký đại lý</h3>
                        <p class="text-white mb-4">Nhận chiết khấu cao và hỗ trợ vận chuyển ngay hôm nay.</p>
                        <a href="#" class="btn btn-warning fw-bold w-100 rounded-pill">Đăng Ký Ngay</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>
<script>
    // Hàm di chuyển slide
    function moveHeroSlide(direction) {
        const track = document.getElementById('heroSliderTrack');
        if (!track) return;

        // Lấy chiều rộng hiện tại của 1 slide
        const slideWidth = track.clientWidth; 
        
        // Cuộn sang trái hoặc phải
        if (direction === 1) {
            track.scrollBy({ left: slideWidth, behavior: 'smooth' });
        } else {
            track.scrollBy({ left: -slideWidth, behavior: 'smooth' });
        }
    }

    // Tự động chạy sau mỗi 5 giây
    setInterval(() => {
        const track = document.getElementById('heroSliderTrack');
        if (!track) return;

        const maxScroll = track.scrollWidth - track.clientWidth;
        
        // Nếu đã cuộn hết thì quay về đầu
        if (track.scrollLeft >= maxScroll - 5) { // trừ 5px sai số
            track.scrollTo({ left: 0, behavior: 'smooth' });
        } else {
            // Chưa hết thì next tiếp
            moveHeroSlide(1);
        }
    }, 5000); 
</script>