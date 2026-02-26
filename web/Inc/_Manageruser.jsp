<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    :root {
        --primary-color: #4e73df;
        --secondary-color: #858796;
        --bg-color: #f8f9fc;
    }

    /* Card bao quanh bảng */
    .card-box {
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        padding: 0; 
        margin-top: 25px;
        overflow: hidden;
        border: 1px solid #eaecf4;
    }

    /* Header bảng */
    .table thead th {
        background-color: #f8f9fc;
        color: #858796;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.8rem;
        padding: 15px 20px;
        border-bottom: 1px solid #eaecf4;
    }

    .table tbody td {
        padding: 15px 20px;
        vertical-align: middle;
        color: #5a5c69;
        border-bottom: 1px solid #f0f0f0;
    }

    /* --- PHẦN QUAN TRỌNG: Ô INPUT ĐẸP --- */
    .input-wrapper {
        position: relative;
        margin-bottom: 20px;
    }

    /* Icon nằm đè lên input */
    .input-wrapper i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #b0b3b8; /* Màu xám nhạt */
        font-size: 1rem;
        z-index: 10;
        transition: 0.3s;
    }

    /* Ô nhập liệu có padding trái để né icon */
    .input-wrapper .form-control {
        padding-left: 45px !important; /* Chừa chỗ cho icon */
        height: 50px; /* Cao hơn chút cho đẹp */
        border-radius: 10px;
        background-color: #fdfdfd;
        border: 1px solid #d1d3e2;
        font-size: 0.95rem;
        color: #495057;
        transition: all 0.2s;
    }

    /* Hiệu ứng khi bấm vào ô input */
    .input-wrapper .form-control:focus {
        background-color: #fff;
        border-color: #4e73df;
        box-shadow: 0 0 0 4px rgba(78, 115, 223, 0.15); /* Viền sáng xanh nhẹ */
    }

    /* Khi focus thì icon đổi màu xanh */
    .input-wrapper:focus-within i {
        color: #4e73df;
    }

    /* Nhãn (Label) phía trên */
    .form-label-custom {
        font-weight: 600;
        font-size: 0.85rem;
        color: #5a5c69;
        margin-bottom: 8px;
        display: block;
        text-transform: uppercase;
    }

    /* Header Modal */
    .modal-content {
        border: none;
        border-radius: 15px;
        box-shadow: 0 15px 50px rgba(0,0,0,0.2);
        overflow: hidden;
    }
    .modal-header {
        border-bottom: 1px solid #f0f0f0;
        padding: 20px 30px;
        background: #fff;
    }
    .modal-title {
        font-weight: 700;
        color: #4e73df;
        font-size: 1.2rem;
    }
    
    .modal-body { padding: 30px; background: #fcfcfd; }
    .modal-footer { border-top: none; padding: 20px 30px; background: #fcfcfd; }

    /* Nút bấm */
    .btn-save { padding: 10px 30px; border-radius: 30px; font-weight: 600; box-shadow: 0 4px 10px rgba(78, 115, 223, 0.3); border: none; }
    .btn-cancel { padding: 10px 25px; border-radius: 30px; background: #eaecf4; color: #858796; font-weight: 600; border: none; }
    .btn-cancel:hover { background: #d1d3e2; }

    /* Fix lỗi Modal đen màn hình */
    .modal { z-index: 10550 !important; }
    .modal-backdrop { z-index: 10500 !important; }
    .error-msg { color: #e74a3b; font-size: 0.8rem; margin-top: 5px; display: none; margin-left: 10px; font-weight: bold;}
    
    /* Avatar & Badge */
    .user-avatar { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; display: flex; align-items: center; justify-content: center; font-weight: bold; margin-right: 15px; }
    .status-badge { padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 600; background-color: #e6fffa; color: #2c7a7b; }
</style>

<div class="container-fluid">
    <div class="row">
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4" style="margin-left: 280px; padding-top: 20px;">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold text-dark m-0">User Management</h3>
                    <p class="text-muted small mb-0">Quản lý danh sách thành viên</p>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <form action="manager-users" method="GET" class="d-flex position-relative">
                        <input class="form-control" type="search" name="search" placeholder="Tìm kiếm..." value="${searchKeyword}" style="border-radius: 50px; padding-left: 20px; width: 250px; height: 40px;">
                        <button class="btn btn-primary position-absolute end-0 top-0 bottom-0 rounded-pill px-3 m-1 d-flex align-items-center justify-content-center" 
                                type="submit" 
                                style="height: 32px; margin-top: 4px!important;">
                            <i class="fas fa-search me-2"></i> Search
                        </button>
                    </form>

                    <button type="button" class="btn btn-primary rounded-pill px-4 shadow-sm" data-bs-toggle="modal" data-bs-target="#addUserModal">
                        <i class="fas fa-plus me-2"></i>Thêm Mới
                    </button>
                </div>
            </div>

            <div class="card-box">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Thành Viên</th>
                                <th>Liên Hệ</th>
                                <th>Giới Tính</th>
                                <th>Vai Trò</th>
                                <th class="text-center">Tác Vụ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${listUser}" var="u">
                                <c:if test="${u.role == ''}"> 
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="user-avatar">${u.getName().substring(0, 1).toUpperCase()}</div>
                                                <div>
                                                    <div class="fw-bold text-dark">${u.getName()}</div>
                                                    <div class="small text-muted">ID: #${u.getId()}</div>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="d-flex flex-column">
                                                <span class="small mb-1"><i class="fas fa-envelope me-2 text-muted"></i>${u.getEmail()}</span>
                                                <span class="small"><i class="fas fa-phone me-2 text-muted"></i>${u.getPhone()}</span>
                                            </div>
                                        </td>
                                        <td>${u.getGender() != null ? u.getGender() : '-'}</td>
                                        <td><span class="status-badge">User Member</span></td>
                                        <td class="text-center">
                                            <button type="button" class="btn btn-light btn-sm rounded-circle mx-1 text-primary" 
                                                    data-bs-toggle="modal" data-bs-target="#editUserModal"
                                                    data-id="${u.getId()}" data-name="${u.getName()}" data-phone="${u.getPhone()}"
                                                    data-gender="${u.getGender()}" data-birthday="${u.getBirthday()}">
                                                <i class="fas fa-pen">Edit</i>
                                            </button>
                                            <a href="delete-user?id=${u.getId()}" class="btn btn-light btn-sm rounded-circle mx-1 text-danger"
                                               onclick="return confirm('Xóa người dùng: ${u.getName()}?');">
                                                <i class="fas fa-trash">Delete</i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:if>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</div>

<div class="modal fade" id="addUserModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="manager-users" method="POST" onsubmit="return validateForm('add')">
                <input type="hidden" name="action" value="add">
                
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-user-plus me-2"></i>Thêm Mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-custom">Họ và Tên</label>
                        <div class="input-wrapper">
                            <i class="fas fa-user"></i>
                            <input type="text" name="name" class="form-control" placeholder="Ví dụ: Nguyễn Văn A" required>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label-custom">Email</label>
                        <div class="input-wrapper">
                            <i class="fas fa-envelope"></i>
                            <input type="email" id="add_email" name="email" class="form-control" placeholder="name@example.com" required>
                        </div>
                        <div id="add_email_error" class="error-msg">Email không hợp lệ!</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label-custom">Số điện thoại</label>
                        <div class="input-wrapper">
                            <i class="fas fa-phone-alt"></i>
                            <input type="text" id="add_phone" name="phone" class="form-control" placeholder="09xxxxxxxx" required>
                        </div>
                        <div id="add_phone_error" class="error-msg">SĐT phải là 10 số!</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label-custom">Mật khẩu</label>
                        <div class="input-wrapper">
                            <i class="fas fa-lock"></i>
                            <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu..." required>
                        </div>
                    </div>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-primary btn-save">Lưu lại</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editUserModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="manager-users" method="POST" onsubmit="return validateForm('edit')">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id" id="edit_id"> 

                <div class="modal-header">
                    <h5 class="modal-title" style="color: #f6c23e;"><i class="fas fa-user-edit me-2"></i>Cập Nhật</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-custom">Họ và Tên</label>
                        <div class="input-wrapper">
                            <i class="fas fa-user"></i>
                            <input type="text" name="name" id="edit_name" class="form-control" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label-custom">Số điện thoại</label>
                        <div class="input-wrapper">
                            <i class="fas fa-phone-alt"></i>
                            <input type="text" name="phone" id="edit_phone" class="form-control" required>
                        </div>
                        <div id="edit_phone_error" class="error-msg">SĐT phải là 10 số!</div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Giới tính</label>
                            <div class="input-wrapper">
                                <i class="fas fa-venus-mars"></i>
                                <select name="gender" id="edit_gender" class="form-select form-control" style="padding-left: 45px;">
                                    <option value="Nam">Nam</option>
                                    <option value="Nữ">Nữ</option>
                                    <option value="Khác">Khác</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Ngày sinh</label>
                            <div class="input-wrapper">
                                <i class="fas fa-calendar-alt"></i>
                                <input type="date" name="birthday" id="edit_birthday" class="form-control">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-warning btn-save text-white">Cập nhật</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Fix Modal
        var modals = document.querySelectorAll('.modal');
        modals.forEach(modal => document.body.appendChild(modal));

        // Xử lý sự kiện khi mở Modal Edit
        var editUserModal = document.getElementById('editUserModal');
        editUserModal.addEventListener('show.bs.modal', function (event) {
            var button = event.relatedTarget;
            
            var id = button.getAttribute('data-id');
            var name = button.getAttribute('data-name');
            var phone = button.getAttribute('data-phone');
            var gender = button.getAttribute('data-gender');
            var birthday = button.getAttribute('data-birthday');

            document.getElementById('edit_id').value = id;
            document.getElementById('edit_name').value = name;
            document.getElementById('edit_phone').value = phone;
            document.getElementById('edit_gender').value = gender;
            document.getElementById('edit_birthday').value = birthday;
        });
    });

    // Hàm Validate
    function validateForm(type) {
        var prefix = (type === 'add') ? 'add_' : 'edit_';
        var isValid = true;
        
        var phoneRegex = /^\d{10}$/;
        var emailRegex = /^[\w-\+]+(\.[\w]+)*@[\w-]+(\.[\w]+)*(\.[a-z]{2,})$/;

        var phoneVal = document.getElementById(prefix + 'phone').value;
        var phoneError = document.getElementById(prefix + 'phone_error');
        if (!phoneRegex.test(phoneVal)) {
            phoneError.style.display = "block";
            isValid = false;
        } else {
            phoneError.style.display = "none";
        }

        if (type === 'add') {
            var emailVal = document.getElementById('add_email').value;
            var emailError = document.getElementById('add_email_error');
            if (!emailRegex.test(emailVal)) {
                emailError.style.display = "block";
                isValid = false;
            } else {
                emailError.style.display = "none";
            }
        }
        return isValid;
    }
</script>