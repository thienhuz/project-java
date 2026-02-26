<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    .profile-card {
        border: none;
        border-radius: 1rem;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.08);
        overflow: hidden;
    }

    .profile-cover {
        height: 160px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); /* Màu gradient đẹp mắt */
        position: relative;
    }

    .profile-avatar-container {
        position: relative;
        margin-top: -80px;
        text-align: center;
    }

    .profile-avatar {
        width: 150px;
        height: 150px;
        object-fit: cover;
        border: 5px solid #fff;
        border-radius: 50%;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        background-color: #fff;
    }

    .info-label {
        font-size: 0.8rem;
        text-transform: uppercase;
        letter-spacing: 1px;
        color: #6c757d; /* Muted color */
        margin-bottom: 0.25rem;
        font-weight: 600;
    }

    .info-value {
        font-size: 1rem;
        font-weight: 500;
        color: #212529;
    }

    .role-badge {
        padding: 0.5em 1em;
        border-radius: 50rem;
        font-size: 0.85rem;
        background-color: #e9ecef;
        color: #495057;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
    }

    .info-group {
        padding: 1rem;
        border-radius: 0.75rem;
        background-color: #f8f9fa; /* Nền nhẹ cho từng block thông tin */
        height: 100%;
        transition: transform 0.2s;
    }
    
    .info-group:hover {
        background-color: #fff;
        box-shadow: 0 0.25rem 0.5rem rgba(0,0,0,0.05);
        transform: translateY(-2px);
    }
</style>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-9 col-xl-8">
            <div class="card profile-card">
                
                <div class="profile-cover"></div>
                
                <div class="card-body pt-0 pb-5">
                    <div class="profile-avatar-container mb-4">
                        <img src="${user.avatar != null ? user.avatar : 'https://via.placeholder.com/150'}" 
                             alt="Avatar" class="profile-avatar">
                        
                        <div class="mt-3">
                            <h3 class="fw-bold text-dark mb-1">${user.name}</h3>
                            <span class="role-badge">
                                <i class="bi bi-shield-check text-primary"></i> ${user.role}
                            </span>
                        </div>
                    </div>

                    <hr class="my-4 opacity-10">

                    <h5 class="mb-4 fw-bold text-secondary ps-2 border-start border-4 border-primary">
                        Thông tin cá nhân
                    </h5>
                    
                    <div class="row g-4">
                        <div class="col-md-6">
                            <div class="info-group">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-envelope text-primary fs-4 me-2"></i>
                                    <div class="info-label mb-0">Email</div>
                                </div>
                                <div class="info-value ps-4 ms-1 text-break">${user.email}</div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="info-group">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-telephone text-success fs-4 me-2"></i>
                                    <div class="info-label mb-0">Số điện thoại</div>
                                </div>
                                <div class="info-value ps-4 ms-1">${user.phone}</div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="info-group">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-person text-info fs-4 me-2"></i>
                                    <div class="info-label mb-0">Giới tính</div>
                                </div>
                                <div class="info-value ps-4 ms-1">
                                    <c:choose>
                                        <c:when test="${user.gender == 'Nam'}">Nam <i class="bi bi-gender-male text-primary ms-1"></i></c:when>
                                        <c:when test="${user.gender == 'Nữ'}">Nữ <i class="bi bi-gender-female text-danger ms-1"></i></c:when>
                                        <c:otherwise>${user.gender}</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="info-group">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-cake2 text-warning fs-4 me-2"></i>
                                    <div class="info-label mb-0">Ngày sinh</div>
                                </div>
                                <div class="info-value ps-4 ms-1">
                                    ${user.birthday != null ? user.birthday : "<span class='text-muted fst-italic'>Chưa cập nhật</span>"}
                                </div>
                            </div>
                        </div>

                        <div class="col-12">
                            <div class="info-group">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-geo-alt text-danger fs-4 me-2"></i>
                                    <div class="info-label mb-0">Địa chỉ</div>
                                </div>
                                <div class="info-value ps-4 ms-1">
                                    <c:choose>
                                        <c:when test="${not empty userAddress}">
                                            ${userAddress.addressDetail}, ${userAddress.city}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted fst-italic">Chưa cập nhật địa chỉ</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <div class="col-12 text-center mt-2">
                            <small class="text-muted">
                                <i class="bi bi-clock-history me-1"></i> Thành viên từ: ${user.createdAt}
                            </small>
                        </div>
                    </div>

                    <div class="d-flex justify-content-center gap-3 mt-5">
                        <a href="${user.role == 'admin' ? 'admin' : 'home'}" class="btn btn-outline-secondary px-4 rounded-pill">
                            <i class="bi bi-arrow-left me-1"></i> Quay lại
                        </a>
                        <a href="edit-profile?id=${user.id}" class="btn btn-primary px-4 rounded-pill shadow-sm">
                            <i class="bi bi-pencil-square me-1"></i> Chỉnh sửa
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>