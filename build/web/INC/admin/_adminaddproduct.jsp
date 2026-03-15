<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:import url="/INC/admin/_headadmin.jsp"/>

<style>
    /* CSS Riêng cho trang Add Product */
    :root { --main-green: #28a745; }

    /* Card Header */
    .card-header-green {
        background-color: var(--main-green);
        color: white;
        padding: 20px 30px;
        border-bottom: none;
    }

    /* Vùng Upload Ảnh Đẹp Mắt */
    .upload-box {
        border: 2px dashed #cbd5e1;
        background-color: #f8f9fa;
        border-radius: 10px;
        height: 320px;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        position: relative;
        overflow: hidden;
        transition: all 0.3s ease;
    }
    .upload-box:hover {
        border-color: var(--main-green);
        background-color: #f0fff4;
    }

    /* Icon và text trong vùng upload */
    #uploadPlaceholder {
        transition: opacity 0.3s;
    }
    #uploadPlaceholder i {
        font-size: 3rem;
        color: #adb5bd;
        margin-bottom: 15px;
    }

    /* Ảnh xem trước */
    #previewImage {
        display: none;
        max-width: 100%;
        max-height: 100%;
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        object-fit: contain;
        z-index: 10;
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

                    <div class="mb-4">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="adminproduct" class="text-decoration-none text-muted">Sản phẩm</a></li>
                                <li class="breadcrumb-item active text-success fw-bold" aria-current="page">Thêm mới</li>
                            </ol>
                        </nav>
                    </div>

                    <div class="row justify-content-center">
                        <div class="col-lg-12"> <div class="card border-0 shadow-sm overflow-hidden">
                                
                                <div class="card-header-green">
                                    <h5 class="mb-0 fw-bold"><i class="fas fa-box-open me-2"></i>THÊM SẢN PHẨM MỚI</h5>
                                </div>

                                <div class="card-body p-5">
                                    <form action="addproduct" method="post" enctype="multipart/form-data">
                                        <input type="hidden" name="action" value="add"> 
                                        
                                        <div class="row g-5">
                                            
                                            <div class="col-md-7">

                                                <div class="mb-4">
                                                    <label class="form-label fw-bold text-uppercase text-secondary small">Tên sản phẩm</label>
                                                    <div class="input-group">
                                                        <span class="input-group-text bg-light"><i class="fas fa-tag text-muted"></i></span>
                                                        <input type="text" name="name" class="form-control form-control-lg" placeholder="Ví dụ: Thức ăn cho gà..." required>
                                                    </div>
                                                </div>

                                                <div class="row mb-4">
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold text-uppercase text-secondary small">Danh mục</label>
                                                        <div class="input-group">
                                                            <span class="input-group-text bg-light"><i class="fas fa-layer-group text-muted"></i></span>
                                                            <select class="form-select" name="id_category" required>
                                                                <option value="" disabled selected>-- Chọn --</option>
                                                                <c:forEach items="${listCategory}" var="c">
                                                                    <option value="${c.category_id}">${c.category_name}</option>
                                                                </c:forEach>
                                                            </select>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold text-uppercase text-secondary small">Trạng thái</label>
                                                        <div class="input-group">
                                                            <span class="input-group-text bg-light"><i class="fas fa-eye text-muted"></i></span>
                                                            <select class="form-select" name="status">
                                                                <option value="1">Đang kinh doanh (Hiện)</option>
                                                                <option value="0">Ngừng kinh doanh (Ẩn)</option>
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="row mb-4">
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold text-uppercase text-secondary small">Giá bán (VNĐ)</label>
                                                        <div class="input-group">
                                                            <span class="input-group-text fw-bold bg-light">₫</span>
                                                            <input type="number" name="price" class="form-control" placeholder="0" min="0" required>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label fw-bold text-uppercase text-secondary small">Số lượng kho</label>
                                                        <div class="input-group">
                                                            <span class="input-group-text bg-light"><i class="fas fa-cubes text-muted"></i></span>
                                                            <input type="number" name="quantity" class="form-control" placeholder="100" min="0" required>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-md-5">
                                                <label class="form-label fw-bold text-uppercase text-secondary small mb-3">Hình ảnh sản phẩm</label>

                                                <label for="fileInput" class="upload-box w-100 shadow-sm">
                                                    
                                                    <div id="uploadPlaceholder" class="text-center">
                                                        <i class="fas fa-cloud-upload-alt"></i>
                                                        <h6 class="fw-bold text-success mb-1">Nhấn để tải ảnh lên</h6>
                                                        <small class="text-muted d-block">Hỗ trợ JPG, PNG, JPEG</small>
                                                    </div>

                                                    <img id="previewImage" src="#" alt="Xem trước">
                                                </label>

                                                <input type="file" name="image" id="fileInput" class="d-none" accept="image/*" onchange="previewFile()" required>
                                                <div class="form-text text-center mt-2">Kích thước khuyến nghị: 500x500px</div>
                                            </div>
                                        </div>

                                        <hr class="my-4 text-muted opacity-25">

                                        <div class="d-flex justify-content-end gap-3">
                                            <a href="adminproduct" class="btn btn-light border px-4 py-2 fw-bold text-secondary">
                                                <i class="fas fa-arrow-left me-2"></i>Quay Lại
                                            </a>
                                            <button type="submit" class="btn btn-success px-5 py-2 fw-bold shadow">
                                                <i class="fas fa-save me-2"></i>LƯU SẢN PHẨM
                                            </button>
                                        </div>

                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>

                </main>
            </div>

            <c:import url="/INC/admin/_footeradmin.jsp"/>

        </div>
    </div>

    <script>
        function previewFile() {
            const preview = document.getElementById('previewImage');
            const placeholder = document.getElementById('uploadPlaceholder');
            const fileInput = document.getElementById('fileInput');
            const file = fileInput.files[0];

            if (file) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block'; // Hiện ảnh
                    placeholder.style.opacity = '0'; // Ẩn placeholder
                }
                reader.readAsDataURL(file);
            } else {
                preview.src = "#";
                preview.style.display = 'none';
                placeholder.style.opacity = '1';
            }
        }
    </script>
</body>