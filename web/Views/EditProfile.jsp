<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:import url="/Inc/Header.jsp" />
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-xl-7"> <div class="card card-edit animate__animated animate__fadeInUp">

                <div class="card-header card-header-custom text-white text-center">
                    <h3 class="mb-1 fw-bold"><i class="bi bi-person-gear me-2"></i>Chỉnh Sửa Hồ Sơ</h3>
                    <p class="mb-0 opacity-75 small">Cập nhật thông tin cá nhân của bạn</p>
                </div>

                <div class="card-body p-4 p-md-5">
                    <form action="edit-profile" method="POST">

                        <div class="row g-4">
                            <div class="col-12">
                                <label class="form-label">Họ và tên</label>
                                <div class="input-group input-group-custom">
                                    <span class="input-group-text input-group-text-custom"><i class="bi bi-person-fill"></i></span>
                                    <input type="text" class="form-control form-control-custom" name="name" 
                                           value="${user.name}" required placeholder="Nhập họ tên hiển thị">
                                </div>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Email <small class="text-muted fw-normal fst-italic ms-1">(Không thể thay đổi)</small></label>
                                <div class="input-group input-group-custom input-readonly">
                                    <span class="input-group-text input-group-text-custom"><i class="bi bi-envelope-fill"></i></span>
                                    <input type="email" class="form-control form-control-custom" value="${user.email}" readonly>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Số điện thoại</label>
                                <div class="input-group input-group-custom">
                                    <span class="input-group-text input-group-text-custom"><i class="bi bi-telephone-fill"></i></span>
                                    <input type="text" class="form-control form-control-custom" name="phone" 
                                           value="${user.phone}" placeholder="Nhập số điện thoại">
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Giới tính</label>
                                <div class="input-group input-group-custom">
                                    <span class="input-group-text input-group-text-custom"><i class="bi bi-gender-ambiguous"></i></span>
                                    <select class="form-select form-control-custom ps-0 border-0 bg-transparent" name="gender">
                                        <option value="Nam" ${user.gender == 'Nam' ? 'selected' : ''}>Nam</option>
                                        <option value="Nữ" ${user.gender == 'Nữ' ? 'selected' : ''}>Nữ</option>
                                        <option value="Khác" ${user.gender == 'Khác' ? 'selected' : ''}>Khác</option>
                                    </select>
                                </div>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label">Ngày sinh</label>
                                <div class="input-group input-group-custom">
                                    <span class="input-group-text input-group-text-custom"><i class="bi bi-calendar-event-fill"></i></span>
                                    <input type="date" class="form-control form-control-custom" name="birthday" value="${user.birthday}">
                                </div>
                            </div>
                        </div>

                        <div class="address-section mt-5">
                            <h6 class="text-primary fw-bold mb-3"><i class="bi bi-geo-alt-fill me-2"></i>Địa chỉ liên hệ</h6>
                            
                            <div class="row g-3">
                                <div class="col-md-12">
                                    <label class="form-label small text-muted">Địa chỉ chi tiết</label>
                                    <div class="input-group input-group-custom bg-white">
                                        <span class="input-group-text input-group-text-custom"><i class="bi bi-house-door"></i></span>
                                        <input type="text" class="form-control form-control-custom" name="addressDetail" 
                                               value="${userAddress.addressDetail}" placeholder="Số nhà, tên đường, phường/xã...">
                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <label class="form-label small text-muted">Tỉnh / Thành phố</label>
                                    <div class="input-group input-group-custom bg-white">
                                        <span class="input-group-text input-group-text-custom"><i class="bi bi-building"></i></span>
                                        <input type="text" class="form-control form-control-custom" name="city" 
                                               value="${userAddress.city}" placeholder="Nhập tên tỉnh/thành phố">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr class="my-4 opacity-10">

                        <div class="d-flex justify-content-end align-items-center gap-3">
                            <a href="profile" class="btn btn-cancel rounded-pill">
                                Hủy bỏ
                            </a>
                            <button type="submit" class="btn btn-save text-white rounded-pill">
                                <i class="bi bi-check-circle-fill me-2"></i>Lưu thay đổi
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<c:import url="/Inc/Footer.jsp" />