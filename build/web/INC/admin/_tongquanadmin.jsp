<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:import url="/INC/admin/_headadmin.jsp"/>
<body>
    <div class="admin-wrapper">
        <div class="sidebar-container">
            <jsp:include page="../admin/_navbaradmin.jsp" />
        </div>
        <div class="main-content-wrapper">
            <jsp:include page="../admin/_headeradmin.jsp" />
            <div class="page-content">
                <main class="content">
                    <div class="content-header mb-4">
                        <div>
                            <p class="breadcrumb mb-1 text-muted small text-uppercase fw-bold">Dashboard > Overview</p>
                            <h2 class="fw-bold m-0 text-success">System Overview</h2>
                            <p class="desc text-muted small">View general insights about your business</p>
                        </div>
                    </div>
                    <div class="row g-3 mb-4">
                        <div class="col-md-3">
                            <div class="card p-3 border-0 shadow-sm border-start border-4 border-success">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <p class="text-uppercase text-muted small fw-bold mb-1">Categories</p>
                                        <h3 class="fw-bold text-dark mb-0">${modelCategories}</h3>
                                    </div>
                                    <i data-lucide="layers" class="text-gray-300" style="width: 40px; height: 40px; color: #ddd;"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card p-3 border-0 shadow-sm border-start border-4 border-primary">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <p class="text-uppercase text-muted small fw-bold mb-1">Orders (Month)</p>
                                        <h3 class="fw-bold text-dark mb-0">${orders}</h3>
                                    </div>
                                    <i data-lucide="shopping-cart" class="text-gray-300" style="width: 40px; height: 40px; color: #ddd;"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card p-3 border-0 shadow-sm border-start border-4 border-info">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <p class="text-uppercase text-muted small fw-bold mb-1">Customers</p>
                                        <h3 class="fw-bold text-dark mb-0">${customers}</h3>
                                    </div>
                                    <i data-lucide="users" class="text-gray-300" style="width: 40px; height: 40px; color: #ddd;"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card p-3 border-0 shadow-sm border-start border-4 border-warning">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <p class="text-uppercase text-muted small fw-bold mb-1">Revenue</p>
                                        <h3 class="fw-bold text-dark mb-0">
                                            <fmt:formatNumber value="${revenue}" type="currency" currencySymbol="₫"/>
                                        </h3>
                                    </div>
                                    <i data-lucide="trending-up" class="text-gray-300" style="width: 40px; height: 40px; color: #ddd;"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                            <h6 class="m-0 fw-bold text-success">Recent Orders</h6>
                            <a href="adminorder" class="btn btn-sm btn-outline-success">View All</a>
                        </div>
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0 align-middle">
                                <thead class="bg-light">
                                    <tr>
                                        <th class="ps-4">Order ID</th>
                                        <th>Date</th>
                                        <th>Status</th>
                                        <th class="text-end pe-4">Amount</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${recentOrders}" var="o">
                                        <tr>
                                            <td class="ps-4 fw-bold">#${o.order_id}</td>
                                            <td class="small text-muted">${o.created_at}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${o.status == 'Pending'}"><span class="badge bg-warning text-dark">Pending</span></c:when>
                                                    <c:when test="${o.status == 'Shipping'}"><span class="badge bg-primary">Shipping</span></c:when>
                                                    <c:when test="${o.status == 'Completed'}"><span class="badge bg-success">Completed</span></c:when>
                                                    <c:otherwise><span class="badge bg-danger">Cancelled</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end pe-4 fw-bold">
                                                <fmt:formatNumber value="${o.total_amount}" type="currency" currencySymbol="₫"/>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </main>
            </div>
            <c:import url="/INC/admin/_footeradmin.jsp"/>
        </div>
    </div>
</body>
</html>
