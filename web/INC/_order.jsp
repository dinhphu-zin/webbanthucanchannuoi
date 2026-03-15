<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container py-5">
     <a class="nav-link nc-nav-link" href="home">Quay Lại</a>
    
    <div class="row">
        <div class="col-md-3">
            <div class="list-group">
                <a href="my-orders" class="list-group-item list-group-item-action active">Lịch sử mua hàng</a>
                
            </div>
        </div>
        
        <div class="col-md-9">
            <c:if test="${empty listOrders}">
                <div class="alert alert-info text-center">
                    Bạn chưa có đơn hàng nào. <a href="home" class="fw-bold">Mua sắm ngay!</a>
                </div>
            </c:if>

            <c:forEach items="${listOrders}" var="o">
                <div class="card mb-3 shadow-sm border-0">
                    <div class="card-header bg-white d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">Đơn hàng #${o.order_id}</span>
                            <span class="text-muted small mx-2">|</span>
                            <span class="text-muted small">${o.created_at}</span>
                        </div>
                        
                        <c:choose>
                            <c:when test="${o.status == 'Pending'}">
                                <span class="badge bg-warning text-dark">Chờ duyệt</span>
                            </c:when>
                            <c:when test="${o.status == 'Shipping'}">
                                <span class="badge bg-primary">Đang giao</span>
                            </c:when>
                            <c:when test="${o.status == 'Completed'}">
                                <span class="badge bg-success">Hoàn thành</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger">Đã hủy</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="mb-1 text-muted">Tổng tiền:</p>
                                <h5 class="text-danger fw-bold">
                                    <fmt:formatNumber value="${o.total_amount}" type="currency" currencySymbol="₫"/>
                                </h5>
                            </div>
                            <a href="my-orders?action=view&id=${o.order_id}" class="btn btn-outline-primary btn-sm">
                                Xem chi tiết
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>