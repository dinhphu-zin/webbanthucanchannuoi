<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    .product-img-box {
        border: 1px solid #e9ecef;
        border-radius: 12px;
        padding: 10px;
        background: #fff;
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
    }

    .price-tag {
        color: #00509d;
        font-size: 1.8rem;
        font-weight: 800;
    }

    .btn-action {
        font-weight: 600;
        text-transform: uppercase;
        transition: 0.3s;
    }
    .btn-action:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0, 80, 157, 0.2);
    }

    .related-card {
        transition: 0.3s;
        border: 1px solid #f0f0f0;
    }
    .related-card:hover {
        border-color: #00509d;
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    }
</style>

<div class="container-fluid shop py-5" style="background-color:#f8f9fa;">
    <div class="container py-5">
        <div class="row g-5">

            <!-- PRODUCT DETAIL -->
            <div class="col-lg-7 col-xl-9">
                <div class="row g-5 align-items-center">

                    <div class="col-xl-6">
                        <div class="product-img-box">
                            <img src="Assets/images/${pro.image}"
                                 class="img-fluid rounded"
                                 style="object-fit:contain; max-height:500px; width:100%;">
                        </div>
                    </div>

                    <div class="col-xl-6">
                        <h2 class="fw-bold mb-3">${pro.name}</h2>
                        

                        <c:forEach items="${lisCategory}" var="c">
                            <c:if test="${c.category_id == pro.id_category}">
                                <small class="text-muted" style="font-size: 20">Category: ${c.category_name}</small>
                            </c:if>
                        </c:forEach>

                        <h3 class="price-tag mb-4">
                            <fmt:formatNumber value="${pro.price}" type="currency" currencySymbol="VND"/>
                        </h3>

                        <div class="mb-4 p-3 bg-white border rounded">
                            <small>
                                <b>SKU:</b> ${pro.product_id}<br>
                                <b>Kho:</b>
                                <c:choose>
                                    <c:when test="${pro.quantity > 0}">
                                        <span class="text-success">Còn ${pro.quantity} sản phẩm</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-danger">Hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </small>
                        </div>

                        <form action="AddToCartServlet" method="Post">
                            <input type="hidden" name="id_product" value="${pro.product_id}">
                            <div class="mb-4 d-flex align-items-center">
                                <span class="me-3 fw-bold">Số lượng:</span>
                                <button type="button" class="btn btn-light"
                                        onclick="updateQuantity(-1)">−</button>

                                <input type="number" id="quantityInput" name="quantity"
                                       class="form-control text-center mx-2"
                                       style="width:80px;"
                                       value="1" min="1" max="${pro.quantity}"
                                       onchange="checkManualInput()">

                                <button type="button" class="btn btn-light"
                                        onclick="updateQuantity(1)">+</button>
                            </div>

                            <div class="d-flex gap-3">
                                <button type="submit" class="btn btn-primary btn-action rounded-pill px-4 py-3 shadow-sm flex-grow-1">
                                    <i class="fa fa-shopping-bag me-2"></i>Thêm vào giỏ
                                </button>

                                <button type="submit" name="action" value="buyNow" 
                                        class="btn btn-outline-primary btn-action rounded-pill px-4 py-3 shadow-sm flex-grow-1">
                                    <i class="fa fa-check me-2"></i>Mua ngay
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- RELATED PRODUCTS -->
<div class="container-fluid py-5">
    <div class="container">
        <h3 class="text-center text-primary fw-bold mb-4">Sản phẩm liên quan</h3>

        <div class="row g-4">
            <c:forEach items="${lisProduct}" var="p">
                <div class="col-md-3">
                    <div class="related-card bg-white p-3 rounded h-100 text-center">
                        <img src="Assets/images/${p.image}"
                             class="img-fluid mb-3"
                             style="height:180px; object-fit:contain;">

                        <c:forEach items="${lisCategory}" var="c">
                            <c:if test="${c.category_id == p.id_category}">
                                <small class="text-muted">${c.category_name}</small>
                            </c:if>
                        </c:forEach>

                        <h6 class="fw-bold mt-2">${p.name}</h6>

                        <p class="text-primary fw-bold">
                            <fmt:formatNumber value="${p.price}" type="currency" currencySymbol="VND"/>
                        </p>

                        <a href="chitietsanpham?id_product=${p.product_id}&id_category=${p.id_category}"
                           class="btn btn-outline-primary rounded-pill w-100">
                            Xem chi tiết
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<script>
    function updateQuantity(change) {
        let input = document.getElementById("quantityInput");
        let value = parseInt(input.value) || 1;
        let max = parseInt(input.max);

        value += change;
        if (value < 1)
            value = 1;
        if (value > max) {
            value = max;
            alert("Kho chỉ còn " + max + " sản phẩm");
        }
        input.value = value;
    }

    function checkManualInput() {
        let input = document.getElementById("quantityInput");
        let value = parseInt(input.value);
        let max = parseInt(input.max);

        if (isNaN(value) || value < 1)
            input.value = 1;
        if (value > max) {
            input.value = max;
            alert("Không đủ hàng trong kho");
        }
    }
</script>
