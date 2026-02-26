<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết đơn hàng #${order.code}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa; /* Nền xám rất nhạt */
            font-family: 'Inter', sans-serif;
            color: #1f2937;
        }

        /* --- Header --- */
        .page-header {
            background: #fff;
            padding: 20px 0;
            border-bottom: 1px solid #e5e7eb;
            margin-bottom: 30px;
        }
        .breadcrumb { margin-bottom: 5px; font-size: 0.85rem; }
        .breadcrumb a { text-decoration: none; color: #6b7280; }
        .order-title { font-size: 1.5rem; font-weight: 700; color: #111827; }

        /* --- Card Styles (Cleaner look) --- */
        .card-clean {
            background: #fff;
            border: 1px solid #e5e7eb; /* Viền mỏng thay vì bóng đổ đậm */
            border-radius: 12px;
            overflow: hidden;
            margin-bottom: 24px;
        }
        
        .card-header-clean {
            background: #fff;
            padding: 15px 20px;
            border-bottom: 1px solid #f3f4f6;
            font-weight: 600;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #374151;
        }

        /* --- Table Styles --- */
        .table-clean th {
            background-color: #f9fafb;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #6b7280;
            padding: 12px 20px;
            border-bottom: 1px solid #e5e7eb;
        }
        .table-clean td {
            padding: 15px 20px;
            vertical-align: middle;
            border-bottom: 1px solid #f3f4f6;
            color: #4b5563;
        }
        .table-clean tr:last-child td { border-bottom: none; }

        .product-box {
            width: 45px; height: 45px;
            background: #f3f4f6;
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            color: #9ca3af; font-size: 1.2rem;
        }

        /* --- Info List (Right Column) --- */
        .info-group { padding: 20px; }
        .info-item {
            display: flex; gap: 15px; margin-bottom: 20px;
        }
        .info-item:last-child { margin-bottom: 0; }
        .info-icon {
            width: 35px; height: 35px;
            background: #eff6ff; color: #3b82f6;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 0.9rem;
            flex-shrink: 0;
        }
        .info-content label {
            display: block; font-size: 0.75rem; text-transform: uppercase;
            color: #9ca3af; font-weight: 600; margin-bottom: 2px;
        }
        .info-content span { font-size: 0.95rem; font-weight: 500; }

        /* --- Payment Summary --- */
        .summary-box { padding: 20px; background: #fff; }
        .summary-row {
            display: flex; justify-content: space-between;
            margin-bottom: 12px; font-size: 0.95rem; color: #4b5563;
        }
        .summary-total {
            border-top: 1px dashed #d1d5db;
            padding-top: 15px; margin-top: 15px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .total-label { font-weight: 700; font-size: 1rem; }
        .total-value { font-weight: 700; font-size: 1.3rem; color: #dc2626; }

        /* --- Badges --- */
        .badge-status { padding: 6px 12px; border-radius: 30px; font-size: 0.85rem; font-weight: 500; }
        .st-1 { background: #fffbeb; color: #b45309; border: 1px solid #fcd34d; }
        .st-2 { background: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }
        .st-3 { background: #f0fdf4; color: #15803d; border: 1px solid #86efac; }
        .st-0 { background: #fef2f2; color: #b91c1c; border: 1px solid #fca5a5; }
    </style>
</head>
<body>
    <c:import url="/Inc/Header.jsp" />

    <div class="page-header">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end">
                <div>
                    <nav aria-label="breadcrumb">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="my-orders">Đơn hàng</a></li>
                            <li class="breadcrumb-item active">Chi tiết</li>
                        </ol>
                    </nav>
                    <div class="d-flex align-items-center gap-3">
                        <h1 class="order-title mb-0">Đơn hàng #${order.code}</h1>
                        <span class="text-muted small">| Ngày đặt: <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                    </div>
                </div>
                <div>
                    <c:choose>
                        <c:when test="${order.status == 1}"><span class="badge-status st-1"><i class="fas fa-spinner fa-spin me-1"></i> Chờ xử lý</span></c:when>
                        <c:when test="${order.status == 2}"><span class="badge-status st-2"><i class="fas fa-truck me-1"></i> Đang giao</span></c:when>
                        <c:when test="${order.status == 3}"><span class="badge-status st-3"><i class="fas fa-check-circle me-1"></i> Hoàn thành</span></c:when>
                        <c:otherwise><span class="badge-status st-0"><i class="fas fa-times-circle me-1"></i> Đã hủy</span></c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <div class="container pb-5">
        <div class="row">
            
            <div class="col-lg-8">
                <div class="card-clean">
                    <div class="card-header-clean">
                        <i class="fas fa-box text-secondary"></i> Danh sách sản phẩm
                    </div>
                    <div class="table-responsive">
                        <table class="table-clean w-100">
                            <thead>
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">Đơn giá</th>
                                    <th class="text-center">Số lượng</th>
                                    <th class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${order.details}" var="d">
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center gap-3">
                                                <div class="product-box">
                                                    <i class="fas fa-cube"></i>
                                                </div>
                                                <div>
                                                    <div class="fw-bold text-dark">${d.productName}</div>
                                                    <small class="text-muted">Mã SP: #${d.productId}</small>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="text-center text-muted">
                                            <fmt:formatNumber value="${d.price}" type="number"/>₫
                                        </td>
                                        <td class="text-center fw-bold">x${d.quantity}</td>
                                        <td class="text-end fw-bold text-primary">
                                            <fmt:formatNumber value="${d.price * d.quantity}" type="number"/>₫
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
                
                <div class="d-block d-lg-none mt-3">
                    <a href="my-orders" class="btn btn-outline-secondary w-100">
                        <i class="fas fa-arrow-left me-2"></i>Quay lại danh sách
                    </a>
                </div>
            </div>

            <div class="col-lg-4">
                
                <div class="card-clean">
                    <div class="card-header-clean">
                        <i class="fas fa-receipt text-secondary"></i> Thanh toán
                    </div>
                    <div class="summary-box">
                        <c:set var="shippingFee" value="30000" />
                        <c:set var="subTotal" value="${order.totalMoney - shippingFee}" />
                        <c:if test="${subTotal < 0}"><c:set var="subTotal" value="0"/></c:if>

                        <div class="summary-row">
                            <span>Tạm tính</span>
                            <span class="fw-bold"><fmt:formatNumber value="${subTotal}" type="number"/>₫</span>
                        </div>
                        <div class="summary-row">
                            <span>Phí vận chuyển</span>
                            <span><fmt:formatNumber value="${shippingFee}" type="number"/>₫</span>
                        </div>
                        
                        <div class="summary-total">
                            <span class="total-label">Tổng cộng</span>
                            <span class="total-value">
                                <fmt:formatNumber value="${order.totalMoney}" type="number"/>₫
                            </span>
                        </div>
                        <div class="text-end text-muted small mt-1">(Đã bao gồm VAT)</div>
                    </div>
                </div>

                <div class="card-clean">
                    <div class="card-header-clean">
                        <i class="fas fa-map-marker-alt text-secondary"></i> Thông tin giao hàng
                    </div>
                    <div class="info-group">
                        <div class="info-item">
                            <div class="info-icon"><i class="fas fa-user"></i></div>
                            <div class="info-content">
                                <label>Người nhận</label>
                                <span>${order.fullname}</span>
                            </div>
                        </div>
                        
                        <div class="info-item">
                            <div class="info-icon"><i class="fas fa-phone"></i></div>
                            <div class="info-content">
                                <label>Số điện thoại</label>
                                <span>${order.phone}</span>
                            </div>
                        </div>

                        <div class="info-item">
                            <div class="info-icon"><i class="fas fa-map"></i></div>
                            <div class="info-content">
                                <label>Địa chỉ</label>
                                <span style="line-height: 1.4; display: block;">${order.address}</span>
                            </div>
                        </div>

                        <c:if test="${not empty order.note}">
                            <div class="info-item">
                                <div class="info-icon" style="background: #fff7ed; color: #ea580c;"><i class="fas fa-note-sticky"></i></div>
                                <div class="info-content">
                                    <label>Ghi chú</label>
                                    <span class="fst-italic text-muted">"${order.note}"</span>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>

                <div class="d-none d-lg-block">
                    <a href="my-orders" class="btn btn-white border w-100 py-2 fw-bold text-secondary">
                        <i class="fas fa-arrow-left me-2"></i> Quay lại danh sách
                    </a>
                </div>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>