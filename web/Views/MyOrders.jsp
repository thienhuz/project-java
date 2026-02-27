<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn hàng của tôi | Thiết Bị Gia Dụng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #0f766e; /* Màu Teal sang trọng, sạch sẽ cho đồ gia dụng */
            --primary-light: #ccfbf1;
            --price-color: #e11d48;   /* Đỏ hồng nổi bật cho giá tiền */
            --bg-body: #f3f4f6;
            --text-main: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            background-color: var(--bg-body);
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: var(--text-main);
        }

        /* Header Section */
        .page-header {
            background: #ffffff;
            padding: 24px 0;
            box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            margin-bottom: 32px;
        }

        .breadcrumb {
            margin-bottom: 8px;
            font-size: 0.875rem;
        }

        .breadcrumb-item a {
            color: var(--text-muted);
            text-decoration: none;
            transition: color 0.2s;
        }

        .breadcrumb-item a:hover {
            color: var(--primary-color);
        }

        .page-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #111827;
            margin: 0;
        }

        /* Order Cards Layout */
        .order-card {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02);
            margin-bottom: 24px;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            overflow: hidden;
        }

        .order-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05);
        }

        .order-header {
            padding: 16px 24px;
            border-bottom: 1px solid #f3f4f6;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #fafafa;
        }

        .order-code {
            font-weight: 700;
            color: #111827;
            font-size: 1.05rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .order-body {
            padding: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
        }

        .order-info-group {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .icon-wrapper {
            width: 56px;
            height: 56px;
            background-color: var(--primary-light);
            color: var(--primary-color);
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .info-label {
            font-size: 0.85rem;
            color: var(--text-muted);
            margin-bottom: 4px;
        }

        .info-value {
            font-weight: 600;
            color: var(--text-main);
            font-size: 1rem;
        }

        .price-text {
            font-weight: 700;
            color: var(--price-color);
            font-size: 1.25rem;
        }

        .order-footer {
            padding: 16px 24px;
            border-top: 1px dashed #e5e7eb;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 12px;
            background-color: #ffffff;
        }

        /* Status Badges */
        .status-badge {
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .st-pending { background-color: #fffbeb; color: #b45309; border: 1px solid #fde68a; }
        .st-shipping { background-color: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }
        .st-done { background-color: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }
        .st-cancel { background-color: #fef2f2; color: #b91c1c; border: 1px solid #fecaca; }

        /* Buttons */
        .btn-custom {
            border-radius: 8px;
            font-weight: 600;
            padding: 8px 20px;
            font-size: 0.9rem;
            transition: all 0.2s;
        }

        .btn-detail {
            background-color: #ffffff;
            color: var(--primary-color);
            border: 1px solid var(--primary-color);
        }

        .btn-detail:hover {
            background-color: var(--primary-light);
            color: var(--primary-color);
        }

        .btn-cancel {
            background-color: #ffffff;
            color: var(--text-muted);
            border: 1px solid #d1d5db;
        }

        .btn-cancel:hover {
            background-color: #fef2f2;
            color: #b91c1c;
            border-color: #fca5a5;
        }

        /* Empty State */
        .empty-state-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 80px 20px;
            text-align: center;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02);
        }

        .empty-icon {
            font-size: 4.5rem;
            color: #cbd5e0;
            margin-bottom: 20px;
        }

        .btn-start-shopping {
            background-color: var(--primary-color);
            color: #ffffff;
            border: none;
            padding: 12px 32px;
            border-radius: 50px;
            font-weight: 600;
            margin-top: 24px;
        }

        .btn-start-shopping:hover {
            background-color: #0f766e;
            opacity: 0.9;
            color: white;
        }
    </style>
</head>
<body>
    <c:import url="/Inc/Header.jsp" />

    <div class="page-header">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="home"><i class="fas fa-home me-1"></i>Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Đơn hàng của tôi</li>
                </ol>
            </nav>
            <h1 class="page-title">Lịch sử mua hàng</h1>
        </div>
    </div>

    <div class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">

                <c:forEach items="${myOrders}" var="o">
                    <div class="order-card">
                        
                        <div class="order-header">
                            <div class="order-code">
                                <i class="fas fa-receipt text-muted"></i>
                                Mã đơn: #${o.code}
                            </div>
                            <div>
                                <c:choose>
                                    <c:when test="${o.status == 1}">
                                        <span class="status-badge st-pending">
                                            <i class="fas fa-spinner fa-spin-pulse"></i> Chờ xử lý
                                        </span>
                                    </c:when>
                                    <c:when test="${o.status == 2}">
                                        <span class="status-badge st-shipping">
                                            <i class="fas fa-truck-fast"></i> Đang giao hàng
                                        </span>
                                    </c:when>
                                    <c:when test="${o.status == 3}">
                                        <span class="status-badge st-done">
                                            <i class="fas fa-check-circle"></i> Đã hoàn thành
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge st-cancel">
                                            <i class="fas fa-times-circle"></i> Đã hủy
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="order-body">
                            <div class="order-info-group">
                                <div class="icon-wrapper">
                                    <i class="fas fa-box-open"></i>
                                </div>
                                <div>
                                    <div class="info-label">Ngày đặt hàng</div>
                                    <div class="info-value">
                                        <i class="far fa-calendar-alt text-muted me-1"></i>
                                        <fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy"/>
                                        <span class="text-muted fw-normal ms-1">
                                            (<fmt:formatDate value="${o.orderDate}" pattern="HH:mm"/>)
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <div class="text-end">
                                <div class="info-label">Tổng thanh toán</div>
                                <div class="price-text">
                                    <fmt:formatNumber value="${o.totalMoney}" type="number"/>₫
                                </div>
                            </div>
                        </div>

                        <div class="order-footer">
                            <c:if test="${o.status == 1}">
                                <a href="my-orders?action=cancel&id=${o.id}" 
                                   class="btn btn-custom btn-cancel"
                                   onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng #${o.code} không? Hành động này không thể hoàn tác.');">
                                    Hủy đơn hàng
                                </a>
                            </c:if>
                            
                            <a href="order-details?id=${o.id}" class="btn btn-custom btn-detail">
                                Xem chi tiết
                            </a>
                        </div>
                    </div>
                    </c:forEach>

                <c:if test="${empty myOrders}">
                    <div class="empty-state-card">
                        <i class="fas fa-shopping-bag empty-icon"></i>
                        <h4 class="fw-bold text-dark mt-3">Bạn chưa có đơn hàng nào</h4>
                        <p class="text-muted mt-2">Cùng khám phá hàng ngàn thiết bị gia dụng hiện đại đang chờ đón bạn.</p>
                        <a href="home" class="btn btn-start-shopping shadow-sm">
                            Bắt đầu mua sắm ngay
                        </a>
                    </div>
                </c:if>

                <div class="text-center mt-5">
                    <a href="home" class="text-decoration-none text-muted fw-medium">
                        <i class="fas fa-arrow-left me-2"></i> Tiếp tục mua sắm
                    </a>
                </div>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>