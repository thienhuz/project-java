<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
    /* CSS Layout */
    body {
        overflow-x: hidden;
        background-color: #f3f4f6;
        font-family: 'Segoe UI', sans-serif;
    }
    .admin-wrapper {
        display: flex;
        width: 100%;
        min-height: 100vh;
    }
    .sidebar-container {
        width: 250px;
        flex-shrink: 0;
        background: #343a40;
        min-height: 100vh;
    }
    .content-container {
        flex-grow: 1;
        width: calc(100% - 250px);
        padding: 0;
    }

    /* Filter Bar Styles */
    .filter-bar {
        background: #fff;
        padding: 15px;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        margin-bottom: 25px;
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }
    .filter-btn {
        text-decoration: none;
        color: #6c757d;
        font-weight: 600;
        font-size: 0.9rem;
        padding: 8px 16px;
        border-radius: 20px;
        border: 1px solid #e9ecef;
        transition: all 0.2s;
        background: #f8f9fa;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }
    .filter-btn:hover {
        background: #e2e6ea;
        color: #495057;
    }

    /* Active States for Filters */
    .filter-btn.active {
        border-color: transparent;
        color: #fff;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .filter-btn.active.all {
        background-color: #343a40;
    }
    .filter-btn.active.st-1 {
        background-color: #f59e0b;
    } /* Vàng */
    .filter-btn.active.st-2 {
        background-color: #3b82f6;
    } /* Xanh dương */
    .filter-btn.active.st-3 {
        background-color: #10b981;
    } /* Xanh lá */
    .filter-btn.active.st-0 {
        background-color: #ef4444;
    } /* Đỏ */

    /* Order Card */
    .admin-order-card {
        background: #fff;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        border: 1px solid #e5e7eb;
        margin-bottom: 20px;
    }
    .card-header-admin {
        padding: 12px 20px;
        border-bottom: 1px solid #f0f0f0;
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #fafafa;
        border-radius: 8px 8px 0 0;
    }
    .info-group label {
        font-size: 0.75rem;
        text-transform: uppercase;
        color: #8898aa;
        font-weight: 600;
        display: block;
    }
    .info-group div {
        font-size: 0.9rem;
        color: #333;
        font-weight: 500;
    }
    .btn-action {
        padding: 5px 15px;
        font-size: 0.85rem;
        border-radius: 4px;
        font-weight: 500;
    }

    .table-compact th {
        font-size: 0.8rem;
        background-color: #f8f9fa;
        color: #6c757d;
    }
    .table-compact td {
        font-size: 0.9rem;
        vertical-align: middle;
    }
</style>

<div class="admin-wrapper">

    <div class="sidebar-container">
        <c:import url="/Inc/Sidebar.jsp" />
    </div>

    <div class="content-container">
        <div class="container-fluid p-4"> 

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="text-gray-800 fw-bold m-2"> Quản lý đơn hàng</h3>
                <span class="badge bg-secondary rounded-pill px-3 py-2">Hiển thị: ${listOrders.size()} đơn</span>
            </div>

            <div class="filter-bar">
                <a href="manager-orders?status=all" class="filter-btn all ${currentStatus == 'all' ? 'active' : ''}">
                    <i class="fas fa-list"></i> Tất cả
                </a>
                <a href="manager-orders?status=1" class="filter-btn st-1 ${currentStatus == '1' ? 'active' : ''}">
                    <i class="fas fa-clock"></i> Chờ duyệt
                </a>
                <a href="manager-orders?status=2" class="filter-btn st-2 ${currentStatus == '2' ? 'active' : ''}">
                    <i class="fas fa-truck"></i> Đang giao
                </a>
                <a href="manager-orders?status=3" class="filter-btn st-3 ${currentStatus == '3' ? 'active' : ''}">
                    <i class="fas fa-check-circle"></i> Hoàn thành
                </a>
                <a href="manager-orders?status=0" class="filter-btn st-0 ${currentStatus == '0' ? 'active' : ''}">
                    <i class="fas fa-times-circle"></i> Đã hủy
                </a>
            </div>

            <c:if test="${empty listOrders}">
                <div class="alert alert-light text-center p-5 shadow-sm border">
                    <i class="fas fa-search fa-3x text-muted mb-3"></i>
                    <h5>Không tìm thấy đơn hàng nào trong mục này!</h5>
                </div>
            </c:if>

            <div class="row"> 
                <div class="col-12">
                    <c:forEach items="${listOrders}" var="o">
                        <div class="admin-order-card">
                            <div class="card-header-admin">
                                <div class="d-flex align-items-center gap-3">
                                    <span class="fw-bold text-primary">#${o.code}</span>
                                    <span class="text-muted small border-start ps-3">
                                        <i class="far fa-calendar-alt me-1"></i> <fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                    </span>
                                </div>
                                <div>
                                    <c:choose>
                                        <c:when test="${o.status == 1}"><span class="badge bg-warning text-dark"><i class="fas fa-clock me-1"></i> Chờ duyệt</span></c:when>
                                        <c:when test="${o.status == 2}"><span class="badge bg-primary"><i class="fas fa-truck me-1"></i> Đang giao</span></c:when>
                                        <c:when test="${o.status == 3}"><span class="badge bg-success"><i class="fas fa-check-circle me-1"></i> Hoàn thành</span></c:when>
                                        <c:otherwise><span class="badge bg-danger"><i class="fas fa-times-circle me-1"></i> Đã hủy</span></c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <div class="p-3">
                                <div class="row">
                                    <div class="col-md-4 border-end">
                                        <h6 class="text-uppercase text-muted fw-bold small mb-3">Thông tin khách hàng</h6>
                                        <div class="mb-3 info-group"><label>Khách hàng</label><div>${o.fullname}</div></div>
                                        <div class="mb-3 info-group"><label>Liên hệ</label><div>${o.phone}</div><div class="text-muted small">${o.email}</div></div>
                                        <div class="mb-3 info-group"><label>Địa chỉ</label><div>${o.address}</div></div>
                                        <c:if test="${not empty o.note}">
                                            <div class="info-group bg-light p-2 rounded"><label>Ghi chú</label><div class="fst-italic text-secondary">"${o.note}"</div></div>
                                        </c:if>
                                    </div>

                                    <div class="col-md-8 ps-md-4">
                                        <h6 class="text-uppercase text-muted fw-bold small mb-3">Chi tiết đơn hàng</h6>
                                        <div class="table-responsive mb-3">
                                            <table class="table table-sm table-compact table-borderless mb-0">
                                                <thead class="border-bottom">
                                                    <tr><th>Sản phẩm</th><th class="text-center">SL</th><th class="text-end">Đơn giá</th><th class="text-end">Thành tiền</th></tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${o.details}" var="d">
                                                        <tr>
                                                            <td>${d.productName}</td>
                                                            <td class="text-center fw-bold">x${d.quantity}</td>
                                                            <td class="text-end text-muted"><fmt:formatNumber value="${d.price}" type="number"/></td>
                                                            <td class="text-end fw-bold"><fmt:formatNumber value="${d.price * d.quantity}" type="number"/></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                                <tfoot class="border-top">
                                                    <tr>
                                                        <td colspan="3" class="text-end pt-3">Tổng tiền:</td>
                                                        <td class="text-end pt-3 text-danger h5 fw-bold"><fmt:formatNumber value="${o.totalMoney}" type="number"/>đ</td>
                                                    </tr>
                                                </tfoot>
                                            </table>
                                        </div>

                                        <div class="d-flex justify-content-end gap-2 border-top pt-3">

                                            <c:if test="${o.status == 1}">
                                                <a href="manager-orders?action=cancel&id=${o.id}&status=${currentStatus}" 
                                                   class="btn btn-outline-danger btn-action"
                                                   onclick="return confirm('Xác nhận hủy đơn hàng #${o.code}?');">
                                                    <i class="fas fa-times me-1"></i> Từ chối
                                                </a>
                                                <a href="manager-orders?action=approve&id=${o.id}&status=${currentStatus}" 
                                                   class="btn btn-primary btn-action text-white">
                                                    <i class="fas fa-check me-1"></i> Duyệt đơn hàng
                                                </a>
                                            </c:if>

                                            <c:if test="${o.status == 2}">
                                                <a href="manager-orders?action=complete&id=${o.id}&status=${currentStatus}" 
                                                   class="btn btn-success btn-action text-white"
                                                   onclick="return confirm('Xác nhận đơn hàng #${o.code} đã giao thành công?');">
                                                    <i class="fas fa-check-double me-1"></i> Xác nhận đã giao
                                                </a>
                                            </c:if>

                                            <c:if test="${o.status == 3}">
                                                <span class="text-success fw-bold small"><i class="fas fa-check-circle"></i> Đơn hàng đã hoàn tất</span>
                                            </c:if>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div> 
    </div> 
</div>