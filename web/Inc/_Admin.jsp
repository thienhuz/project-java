<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    /* Style cho các thẻ Card thống kê */
    .stats-card {
        border: none;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        transition: transform 0.3s;
        overflow: hidden;
        color: white;
        height: 100%;
    }
    .stats-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
    }
    
    /* Màu Gradient */
    .bg-gradient-primary { background: linear-gradient(135deg, #4e73df 0%, #224abe 100%); }
    .bg-gradient-success { background: linear-gradient(135deg, #1cc88a 0%, #13855c 100%); }
    .bg-gradient-warning { background: linear-gradient(135deg, #f6c23e 0%, #dda20a 100%); }
    
    .stats-icon { font-size: 2.5rem; opacity: 0.3; }
    .stats-number { font-size: 2rem; font-weight: 700; }
    .stats-label { font-size: 0.9rem; text-transform: uppercase; letter-spacing: 1px; opacity: 0.8; }

    /* Bảng cảnh báo */
    .alert-table-card {
        background: #fff;
        border-radius: 15px;
        border: none;
        box-shadow: 0 0 20px rgba(0,0,0,0.05);
        margin-top: 30px;
    }
    .table-header-custom {
        background-color: #f8f9fc;
        border-bottom: 1px solid #e3e6f0;
        padding: 20px;
        border-top-left-radius: 15px;
        border-top-right-radius: 15px;
    }
    .product-thumb-small {
        width: 45px; height: 45px; object-fit: cover; border-radius: 8px; border: 1px solid #eee;
    }
</style>

<div class="container-fluid">
    <div class="row">
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4" style="margin-left: 280px; padding-top: 30px;">
            
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-dark">Dashboard Overview</h2>
                    <p class="text-muted">Tổng quan tình hình hoạt động</p>
                </div>
                <div>
                    <a href="admin" class="btn btn-sm btn-outline-primary">
                        <i class="fas fa-sync-alt me-1"></i> Làm mới dữ liệu
                    </a>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <div class="card stats-card bg-gradient-primary">
                        <div class="card-body d-flex justify-content-between align-items-center p-4">
                            <div>
                                <div class="stats-label">Thành Viên</div>
                                <div class="stats-number">${totalUsers}</div>
                                <small>Tài khoản đăng ký</small>
                            </div>
                            <i class="fas fa-users stats-icon"></i>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stats-card bg-gradient-success">
                        <div class="card-body d-flex justify-content-between align-items-center p-4">
                            <div>
                                <div class="stats-label">Sản Phẩm</div>
                                <div class="stats-number">${totalProducts}</div>
                                <small>Tổng mã hàng trong kho</small>
                            </div>
                            <i class="fas fa-box-open stats-icon"></i>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stats-card bg-gradient-warning text-white">
                        <div class="card-body d-flex justify-content-between align-items-center p-4">
                            <div>
                                <div class="stats-label">Cần Nhập Hàng</div>
                                <div class="stats-number">${lowStockCount}</div>
                                <small>Sản phẩm số lượng &le; 10</small>
                            </div>
                            <i class="fas fa-exclamation-triangle stats-icon"></i>
                        </div>
                    </div>
                </div>
            </div>

            <c:if test="${lowStockCount > 0}">
                <div class="card alert-table-card">
                    <div class="table-header-custom d-flex justify-content-between align-items-center">
                        <h5 class="m-0 fw-bold text-danger">
                            <i class="fas fa-fire me-2"></i>Danh sách sắp hết hàng
                        </h5>
                        <a href="manager-products" class="btn btn-sm btn-primary">Đến quản lý kho</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="bg-light">
                                    <tr>
                                        <th class="ps-4">Sản phẩm</th>
                                        <th>Giá bán</th>
                                        <th>Tồn kho</th>
                                        <th class="text-center">Trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${lowStockList}" var="p">
                                        <tr>
                                            <td class="ps-4">
                                                <div class="d-flex align-items-center">
                                                    <c:set var="imgUrl" value="default.png" />
                                                    <c:if test="${p.getImage() != null && p.getImage() != ''}">
                                                        <c:choose>
                                                            <c:when test="${p.getImage().startsWith('http')}">
                                                                <c:set var="imgUrl" value="${p.getImage()}" />
                                                            </c:when>
                                                            <c:otherwise>
                                                                <c:set var="imgUrl" value="images/${p.getImage()}" />
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:if>

                                                    <img src="${imgUrl}" 
                                                         class="product-thumb-small me-3" 
                                                         onerror="this.onerror=null; this.src='https://via.placeholder.com/45'"
                                                         alt="Product">
                                                    
                                                    <div>
                                                        <div class="fw-bold text-dark">${p.getName()}</div>
                                                        <small class="text-muted">ID: #${p.getId()}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><fmt:formatNumber value="${p.getPrice()}" type="number" pattern="#,###"/> đ</td>
                                            <td class="fw-bold text-danger fs-5">${p.getQuantity()}</td>
                                            <td class="text-center">
                                                <span class="badge bg-danger">Low Stock</span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </c:if>
            
            <c:if test="${lowStockCount == 0}">
                <div class="alert alert-success mt-4 d-flex align-items-center p-4 shadow-sm" role="alert" style="border-radius: 15px;">
                    <i class="fas fa-check-circle fa-2x me-3"></i>
                    <div>
                        <h4 class="alert-heading m-0 fw-bold">Kho hàng ổn định!</h4>
                        <p class="mb-0">Tuyệt vời, hiện tại không có sản phẩm nào dưới định mức tồn kho (10 sản phẩm).</p>
                    </div>
                </div>
            </c:if>

        </main>
    </div>
</div>