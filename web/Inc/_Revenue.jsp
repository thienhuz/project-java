<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    :root {
        --success-color: #1cc88a;
        --success-dark: #13855c;
        --sidebar-width: 250px; /* Chiều rộng thanh sidebar của bạn */
    }

    /* --- FIX LAYOUT: Đẩy nội dung sang phải để tránh Sidebar --- */
    .content-container {
        margin-left: var(--sidebar-width); /* Chừa chỗ cho sidebar */
        width: calc(100% - var(--sidebar-width));
        padding: 30px;
        transition: all 0.3s;
    }
    
    /* Responsive: Trên mobile thì full màn hình */
    @media (max-width: 768px) {
        .content-container {
            margin-left: 0;
            width: 100%;
        }
    }
    /* ----------------------------------------------------------- */
    
    .revenue-card {
        background: linear-gradient(135deg, var(--success-color) 0%, var(--success-dark) 100%);
        color: white;
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 5px 15px rgba(28, 200, 138, 0.3);
        margin-bottom: 30px;
        position: relative;
        overflow: hidden;
    }
    
    .revenue-card .icon-bg {
        position: absolute;
        right: 20px;
        top: 50%;
        transform: translateY(-50%);
        font-size: 5rem;
        opacity: 0.2;
    }

    .table-container {
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.05);
        border: 1px solid #eaecf4;
        padding: 20px;
    }
    
    .table thead th {
        background-color: #f8f9fc;
        border-bottom: 2px solid #eaecf4;
        color: #858796;
        text-transform: uppercase;
        font-size: 0.85rem;
    }
</style>

<div class="admin-wrapper">
    <div class="content-container">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="text-gray-800 fw-bold m-0">Báo cáo doanh thu</h3>
        </div>

        <div class="revenue-card">
            <div class="position-relative z-1">
                <h5 class="text-uppercase opacity-75 mb-2">Tổng doanh thu thực tế (Đơn thành công)</h5>
                <h1 class="fw-bold mb-0" style="font-size: 3rem;">
                    <fmt:formatNumber value="${totalRevenue}" type="number"/> đ
                </h1>
                <div class="mt-3 opacity-75">
                    <i class="fas fa-check-circle me-1"></i> 
                    Tổng số đơn hàng: <strong>${listOrders != null ? listOrders.size() : 0}</strong> đơn
                </div>
            </div>
            <i class="fas fa-coins icon-bg"></i>
        </div>

        <div class="table-container">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-bold text-gray-800 m-0">Chi tiết giao dịch</h5>
                <button class="btn btn-sm btn-success shadow-sm" onclick="window.print()">
                    <i class="fas fa-print fa-sm text-white-50 me-1"></i> In báo cáo
                </button>
            </div>
            
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã đơn hàng</th>
                            <th>Ngày hoàn thành</th>
                            <th>Khách hàng</th>
                            <th>Số ĐT</th>
                            <th class="text-end">Giá trị đơn</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${not empty listOrders}">
                            <c:forEach items="${listOrders}" var="o" varStatus="loop">
                                <tr>
                                    <td>${loop.index + 1}</td>
                                    <td><span class="badge bg-light text-dark border">#${o.code}</span></td>
                                    <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td class="fw-bold">${o.fullname}</td>
                                    <td>${o.phone}</td>
                                    <td class="text-end fw-bold text-success">
                                        +<fmt:formatNumber value="${o.totalMoney}" type="number"/> đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:if>
                        
                        <c:if test="${empty listOrders}">
                            <tr>
                                <td colspan="6" class="text-center py-5 text-muted">
                                    <i class="fas fa-file-invoice-dollar fa-3x mb-3"></i>
                                    <p>Chưa có đơn hàng nào hoàn thành.</p>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                    <tfoot class="table-light">
                        <tr>
                            <td colspan="5" class="text-end fw-bold text-uppercase p-3">Tổng cộng:</td>
                            <td class="text-end fw-bold text-success p-3 h5 m-0">
                                <fmt:formatNumber value="${totalRevenue}" type="number"/> đ
                            </td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>

    </div>
</div>