<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Trang chủ - Shopee Style</title>

        <!-- CSS -->
        <style>
            body {
                background: #f5f5f5;
            }

            .product-card {
                border-radius: 10px;
                overflow: hidden;
                transition: 0.25s;
                background: white;
                border: 1px solid #eee;
            }

            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            }

            .product-card img {
                width: 100%;
                aspect-ratio: 1/1;
                object-fit: cover;
            }

            .product-name {
                font-size: 15px;
                font-weight: 500;
                margin-bottom: 4px;
                height: 40px;
                overflow: hidden;
            }

            .product-price {
                color: #ff5722;
                font-weight: 600;
                font-size: 17px;
            }

            .section-title {
                font-size: 24px;
                font-weight: bold;
                border-left: 5px solid #ff5722;
                padding-left: 10px;
                margin-bottom: 18px;
            }
        </style>
    </head>

    <body>

        <!-- =================== TRƯỜNG HỢP KHÔNG CHỌN DANH MỤC =================== -->
        <c:if test="${requestScope.id_category == null}">
            <c:forEach items="${listCategory}" var="c">

                <section class="container my-5">

                    <h3 class="section-title">${c.category_name}</h3>

                    <div class="row mt-4">

                        <c:forEach items="${listProduct}" var="p">
                            <c:if test="${p.id_category == c.category_id && p.status == true}">

                                <div class="col-lg-2 col-md-3 col-sm-4 col-6 mb-4">
                                    <div class="product-card">

                                        <img src="Assets/images/${p.image}" />

                                        <div class="p-2">
                                            <div class="product-name">${p.name}</div>
                                            <div class="product-price">${p.price} VND</div>

                                            <a href="
                                               <c:if test="${user == null}">
                                                   login
                                               </c:if>
                                               <c:if test="${user != null}">
                                                   chitietsanpham?id_product=${p.product_id}&id_category=${c.category_id}
                                               </c:if>
                                               "class="btn btn-sm btn-warning w-100 mt-2">
                                                Chi Tiết Sản Phẩm
                                            </a>
                                        </div>

                                    </div>
                                </div>

                            </c:if>
                        </c:forEach>

                    </div>

                </section>

            </c:forEach>
        </c:if>



        <!-- =================== TRƯỜNG HỢP CÓ CHỌN DANH MỤC =================== -->
        <c:if test="${requestScope.id_category != null}">
            <c:forEach items="${listCategory}" var="c">
                <c:if test="${c.category_id == id_category}">

                    <section class="container my-5">

                        <h3 class="section-title">${c.category_name}</h3>

                        <div class="row mt-4">

                            <c:forEach items="${listProduct}" var="p">
                                <c:if test="${p.id_category == c.category_id && p.status == true}">

                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6 mb-4">
                                        <div class="product-card">

                                            <img src="Assets/images/${p.image}" />

                                            <div class="p-2">
                                                <div class="product-name">${p.name}</div>
                                                <div class="product-price">${p.price} VND</div>

                                                <a href="
                                                   <c:if test="${user == null}">
                                                   login
                                                    </c:if>
                                                    <c:if test="${user != null}">
                                                        chitietsanpham?id_product=${p.product_id}&id_category=${c.category_id}
                                                    </c:if>"
                                                    class="btn btn-sm btn-warning w-100 mt-2">
                                                    Chi Tiết Sản Phẩm
                                                </a>
                                            </div>

                                        </div>
                                    </div>

                                </c:if>
                            </c:forEach>

                        </div>

                    </section>

                </c:if>
            </c:forEach>
        </c:if>

    </body>
</html>
