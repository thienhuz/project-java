<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn hàng của tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Inter', sans-serif;
            color: #495057;
        }

        .page-header {
            background: #fff;
            padding: 20px 0;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .breadcrumb {
            margin-bottom: 0;
            font-size: 0.9rem;
        }

        .main-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow: hidden;
            background: #fff;
        }

        .table thead th {
            background-color: #f8f9fa;
            color: #6c757d;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.5px;
            padding: 15px 20px;
            border-bottom: 1px solid #edf2f7;
        }

        .table tbody td {
            padding: 16px 20px;
            vertical-align: middle;
            border-bottom: 1px solid #edf2f7;
            font-size: 0.95rem;
        }

        .table tbody tr:last-child td {
            border-bottom: none;
        }

        .table tbody tr:hover {
            background-color: #fcfcfc;
        }

        /* Status Badges */
        .status-badge {
            padding: 6px 12px;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .st-pending { background-color: #fff8c5; color: #b7791f; border: 1px solid #f6e05e; } /* Chờ xử lý: Vàng */
        .st-shipping { background-color: #ebf8ff; color: #2b6cb0; border: 1px solid #bee3f8; } /* Đang giao: Xanh dương */
        .st-done { background-color: #f0fff4; color: #2f855a; border: 1px solid #c6f6d5; }     /* Hoàn thành: Xanh lá */
        .st-cancel { background-color: #fff5f5; color: #c53030; border: 1px solid #fed7d7; }    /* Hủy: Đỏ */

        .order-code {
            font-family: monospace;
            font-weight: 700;
            color: #4a5568;
            font-size: 1rem;
        }

        .price-text {
            font-weight: 700;
            color: #2d3748;
        }

        .btn-action {
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 500;
            padding: 6px 12px;
            transition: all 0.2s;
        }
        
        .btn-outline-secondary:hover {
            background-color: #e2e8f0;
            color: #2d3748;
            border-color: #cbd5e0;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }
        .empty-icon {
            font-size: 4rem;
            color: #cbd5e0;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <c:import url="/Inc/Header.jsp" />

    <div class="page-header">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="home" class="text-decoration-none text-muted">Trang chủ</a></li>
                    <li class="breadcrumb-item active text-dark" aria-current="page">Đơn hàng của tôi</li>
                </ol>
            </nav>
            <h3 class="mt-2 fw-bold text-dark">Lịch sử mua hàng</h3>
        </div>
    </div>

    <div class="container mb-5">
        <div class="main-card">
            <div class="table-responsive">
                <table class="table mb-0">
                    <thead>
                        <tr>
                            <th>Mã đơn hàng</th>
                            <th>Ngày đặt hàng</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                            <th class="text-end">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${myOrders}" var="o">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="bg-light rounded p-2 me-2 text-center" style="width: 40px; height: 40px;">
                                            <i class="fas fa-box text-secondary"></i>
                                        </div>
                                        <div>
                                            <div class="order-code">#${o.code}</div>
                                        </div>
                                    </div>
                                </td>
                                
                                <td>
                                    <div class="text-muted">
                                        <i class="far fa-calendar-alt me-1"></i>
                                        <fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy"/>
                                    </div>
                                    <div class="small text-muted">
                                        <i class="far fa-clock me-1"></i>
                                        <fmt:formatDate value="${o.orderDate}" pattern="HH:mm"/>
                                    </div>
                                </td>

                                <td>
                                    <span class="price-text text-primary">
                                        <fmt:formatNumber value="${o.totalMoney}" type="number"/>₫
                                    </span>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${o.status == 1}">
                                            <span class="status-badge st-pending">
                                                <i class="fas fa-spinner fa-spin-pulse"></i> Chờ xử lý
                                            </span>
                                        </c:when>
                                        <c:when test="${o.status == 2}">
                                            <span class="status-badge st-shipping">
                                                <i class="fas fa-truck-fast"></i> Đang giao
                                            </span>
                                        </c:when>
                                        <c:when test="${o.status == 3}">
                                            <span class="status-badge st-done">
                                                <i class="fas fa-check-circle"></i> Hoàn thành
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge st-cancel">
                                                <i class="fas fa-times-circle"></i> Đã hủy
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="text-end">
                                    <a href="order-details?id=${o.id}" class="btn btn-action btn-outline-primary" title="Xem chi tiết">
                                        Chi tiết
                                    </a>

                                    <c:if test="${o.status == 1}">
                                        <a href="my-orders?action=cancel&id=${o.id}" 
                                           class="btn btn-action btn-outline-danger ms-2"
                                           onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng #${o.code} không? Hành động này không thể hoàn tác.');"
                                           title="Hủy đơn hàng">
                                            Hủy đơn
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty myOrders}">
                            <tr>
                                <td colspan="5">
                                    <div class="empty-state">
                                        <i class="fas fa-shopping-basket empty-icon"></i>
                                        <h4>Bạn chưa có đơn hàng nào</h4>
                                        <p class="text-muted">Hãy khám phá các sản phẩm tuyệt vời của chúng tôi ngay hôm nay.</p>
                                        <a href="home" class="btn btn-primary mt-3 px-4 py-2 rounded-pill">
                                            Bắt đầu mua sắm
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
        
        <div class="text-center mt-4">
            <a href="home" class="text-decoration-none text-muted small">
                <i class="fas fa-arrow-left me-1"></i> Quay lại trang chủ
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>