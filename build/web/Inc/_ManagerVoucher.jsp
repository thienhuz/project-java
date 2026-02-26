<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    /* --- GIỮ NGUYÊN CSS STYLE ĐỂ ĐỒNG BỘ --- */
    :root {
        --primary-gradient: linear-gradient(135deg, #4e73df 0%, #224abe 100%);
        --success-gradient: linear-gradient(135deg, #1cc88a 0%, #13855c 100%);
        --bg-light: #f8f9fc;
    }
    .card-box { background: #ffffff; border-radius: 16px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05); padding: 0; margin-top: 25px; overflow: hidden; border: 1px solid #eaecf4; }
    .table thead th { background-color: #f8f9fc; color: #858796; font-weight: 700; text-transform: uppercase; font-size: 0.8rem; padding: 15px 20px; border-bottom: 1px solid #eaecf4; }
    .table tbody td { padding: 15px 20px; vertical-align: middle; color: #5a5c69; border-bottom: 1px solid #f0f0f0; }
    
    /* Style riêng cho Voucher */
    .voucher-code { background: #e8f0fe; color: #2c58a0; font-weight: 700; padding: 5px 10px; border-radius: 8px; border: 1px dashed #4e73df; font-family: monospace; font-size: 1rem; }
    .discount-tag { font-weight: 700; color: #e74a3b; font-size: 0.95rem; }

    .stock-badge { padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 600; }
    .stock-in { background-color: #e6fffa; color: #1cc88a; border: 1px solid #b2f5ea; }
    .stock-low { background-color: #fff5f5; color: #e74a3b; border: 1px solid #fed7d7; }
    .status-active { background-color: #e6fffa; color: #1cc88a; }
    .status-hidden { background-color: #f1f3f9; color: #858796; }

    /* Form Input & Search */
    .input-wrapper { position: relative; margin-bottom: 20px; }
    .input-wrapper i { position: absolute; left: 15px; top: 50%; transform: translateY(-50%); color: #b0b3b8; font-size: 1rem; z-index: 10; transition: 0.3s; }
    .input-wrapper .form-control { padding-left: 45px !important; height: 50px; border-radius: 10px; background-color: #fdfdfd; border: 1px solid #d1d3e2; color: #495057; }
    .input-wrapper .form-control:focus { background-color: #fff; border-color: #4e73df; box-shadow: 0 0 0 4px rgba(78, 115, 223, 0.15); }
    .input-wrapper:focus-within i { color: #4e73df; }
    .form-label-custom { font-weight: 600; font-size: 0.85rem; color: #5a5c69; margin-bottom: 8px; display: block; text-transform: uppercase; }

    /* Modal & Button */
    .modal-content { border: none; border-radius: 15px; box-shadow: 0 15px 50px rgba(0,0,0,0.2); overflow: hidden; }
    .modal-header { border-bottom: 1px solid #f0f0f0; padding: 20px 30px; background: #fff; }
    .modal-title { font-weight: 700; font-size: 1.2rem; }
    .modal-body { padding: 30px; background: #fcfcfd; }
    .modal-footer { border-top: none; padding: 20px 30px; background: #fcfcfd; }
    .btn-save { padding: 10px 30px; border-radius: 30px; font-weight: 600; border: none; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
    .btn-cancel { padding: 10px 25px; border-radius: 30px; background: #eaecf4; color: #858796; font-weight: 600; border: none; }
    .btn-add-new { background: var(--success-gradient); border: none; border-radius: 50px; padding: 10px 25px; font-weight: 600; box-shadow: 0 4px 10px rgba(28, 200, 138, 0.3); }

    .modal { z-index: 10550 !important; }
    .modal-backdrop { z-index: 10500 !important; }
</style>

<div class="container-fluid">
    <div class="row">
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4" style="margin-left: 280px; padding-top: 20px;">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold text-dark m-0">Voucher Management</h3>
                    <p class="text-muted small mb-0">Quản lý mã giảm giá và khuyến mãi</p>
                </div>
                
                <div class="d-flex align-items-center gap-3">
                    <form action="manager-vouchers" method="GET" class="d-flex position-relative">
                        <input class="form-control" type="search" name="search" placeholder="Tìm mã voucher..." 
                               value="${searchKeyword}" style="border-radius: 50px; padding-left: 20px; width: 250px; height: 40px;">
                        
                        <button class="btn btn-primary position-absolute end-0 top-0 bottom-0 rounded-pill px-3 m-1 d-flex align-items-center justify-content-center" 
                                type="submit" style="height: 32px; margin-top: 4px!important;">
                            <i class="fas fa-search me-2"></i> Search
                        </button>
                    </form>

                    <button type="button" class="btn btn-success btn-add-new text-white" data-bs-toggle="modal" data-bs-target="#addVoucherModal">
                        <i class="fas fa-plus-circle me-2"></i> Create Voucher
                    </button>
                </div>
            </div>

            <div class="card-box">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th scope="col" width="5%">ID</th>
                                <th scope="col" width="20%">Mã Code</th> 
                                <th scope="col" width="20%">Giảm Giá</th>
                                <th scope="col">Số Lượng</th>
                                <th scope="col">Hết Hạn</th>
                                <th scope="col">Trạng Thái</th>
                                <th scope="col" class="text-center">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${vouchers}" var="v">
                                <tr>
                                    <td><span class="text-muted fw-bold">#${v.id}</span></td>
                                    
                                    <td>
                                        <span class="voucher-code">${v.code}</span>
                                    </td>
                                    
                                    <td>
                                        <span class="discount-tag">
                                            -<fmt:formatNumber value="${v.discountAmount}" type="number" pattern="#,###"/> đ
                                        </span>
                                    </td>
                                    
                                    <td>
                                        <c:choose>
                                            <c:when test="${v.quantity > 0}">
                                                <span class="stock-badge stock-in">Còn lại: ${v.quantity}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="stock-badge stock-low">Hết mã</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td class="text-dark fw-bold">
                                        ${v.expiryDate}
                                    </td>

                                    <td>
                                        <c:if test="${v.status}">
                                            <span class="badge status-active p-2"><i class="fas fa-check-circle me-1"></i> Active</span>
                                        </c:if>
                                        <c:if test="${!v.status}">
                                            <span class="badge status-hidden p-2"><i class="fas fa-lock me-1"></i> Hidden</span>
                                        </c:if>
                                    </td>

                                    <td class="text-center">
                                        <button type="button" class="btn btn-light btn-sm rounded-circle mx-1 text-primary shadow-sm"
                                                data-bs-toggle="modal" 
                                                data-bs-target="#editVoucherModal"
                                                data-id="${v.id}"
                                                data-code="${v.code}"
                                                data-discount="${v.discountAmount}"
                                                data-quantity="${v.quantity}"
                                                data-expiry="${v.expiryDate}"
                                                data-status="${v.status}">
                                            <i class="fas fa-pen">Edit</i>
                                        </button>
                                        <a href="manager-vouchers?action=delete&id=${v.id}" 
                                           class="btn btn-light btn-sm rounded-circle mx-1 text-danger shadow-sm" 
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa Voucher: ${v.code}?');">
                                            <i class="fas fa-trash">Delete</i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty vouchers}">
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="fas fa-ticket-alt fa-3x mb-3"></i><br>
                                        Chưa có voucher nào trong hệ thống.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</div>

<div class="modal fade" id="addVoucherModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <form action="manager-vouchers" method="POST">
          <input type="hidden" name="action" value="add">
          
          <div class="modal-header" style="border-bottom: 2px solid #1cc88a;">
            <h5 class="modal-title text-success"><i class="fas fa-ticket-alt me-2"></i>Thêm Voucher Mới</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          
          <div class="modal-body">
            <div class="mb-3">
                <label class="form-label-custom">Mã Code</label>
                <div class="input-wrapper">
                    <i class="fas fa-barcode"></i>
                    <input type="text" name="code" class="form-control" placeholder="VD: SALE50" required>
                </div>
            </div>
            
            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số tiền giảm</label>
                    <div class="input-wrapper">
                        <i class="fas fa-dollar-sign"></i>
                        <input type="number" name="discountAmount" class="form-control" placeholder="0" required min="0">
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số lượng phát hành</label>
                    <div class="input-wrapper">
                        <i class="fas fa-layer-group"></i>
                        <input type="number" name="quantity" class="form-control" placeholder="0" required min="1">
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Ngày hết hạn</label>
                    <div class="input-wrapper">
                        <i class="fas fa-calendar-alt"></i>
                        <input type="date" name="expiryDate" class="form-control" required>
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Trạng thái</label>
                    <div class="input-wrapper">
                        <i class="fas fa-toggle-on"></i>
                        <select name="status" class="form-control" style="padding-left: 45px;">
                            <option value="true">Active (Hoạt động)</option>
                            <option value="false">Hidden (Ẩn)</option>
                        </select>
                    </div>
                </div>
            </div>
          </div>
          
          <div class="modal-footer">
            <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Hủy bỏ</button>
            <button type="submit" class="btn btn-save text-white" style="background: var(--success-gradient);">Lưu Voucher</button>
          </div>
      </form>
    </div>
  </div>
</div>

<div class="modal fade" id="editVoucherModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <form action="manager-vouchers" method="POST">
          <input type="hidden" name="action" value="edit">
          <input type="hidden" name="id" id="edit_id"> 
          
          <div class="modal-header" style="border-bottom: 2px solid #4e73df;">
            <h5 class="modal-title text-primary"><i class="fas fa-edit me-2"></i>Cập Nhật Voucher</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          
          <div class="modal-body">
            <div class="mb-3">
                <label class="form-label-custom">Mã Code</label>
                <div class="input-wrapper">
                    <i class="fas fa-barcode"></i>
                    <input type="text" name="code" id="edit_code" class="form-control" required>
                </div>
            </div>
            
            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số tiền giảm</label>
                    <div class="input-wrapper">
                        <i class="fas fa-dollar-sign"></i>
                        <input type="number" name="discountAmount" id="edit_discount" class="form-control" required min="0">
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số lượng</label>
                    <div class="input-wrapper">
                        <i class="fas fa-layer-group"></i>
                        <input type="number" name="quantity" id="edit_quantity" class="form-control" required min="0">
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Ngày hết hạn</label>
                    <div class="input-wrapper">
                        <i class="fas fa-calendar-alt"></i>
                        <input type="date" name="expiryDate" id="edit_expiry" class="form-control" required>
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Trạng thái</label>
                    <div class="input-wrapper">
                        <i class="fas fa-toggle-on"></i>
                        <select name="status" id="edit_status" class="form-control" style="padding-left: 45px;">
                            <option value="true">Active (Hoạt động)</option>
                            <option value="false">Hidden (Ẩn)</option>
                        </select>
                    </div>
                </div>
            </div>
          </div>
          
          <div class="modal-footer">
            <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Hủy bỏ</button>
            <button type="submit" class="btn btn-save text-white" style="background: var(--primary-gradient);">Cập nhật</button>
          </div>
      </form>
    </div>
  </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        // Di chuyển modal ra ngoài main để không bị lỗi backdrop
        var modals = document.querySelectorAll('.modal');
        modals.forEach(function(modal) {
            document.body.appendChild(modal);
        });

        // Xử lý sự kiện khi mở Modal Edit
        var editModal = document.getElementById('editVoucherModal');
        editModal.addEventListener('show.bs.modal', function (event) {
            var button = event.relatedTarget; // Nút được nhấn
            
            // Lấy dữ liệu từ attribute data-*
            var id = button.getAttribute('data-id');
            var code = button.getAttribute('data-code');
            var discount = button.getAttribute('data-discount');
            var quantity = button.getAttribute('data-quantity');
            var expiry = button.getAttribute('data-expiry');
            var status = button.getAttribute('data-status');

            // Điền vào form
            document.getElementById('edit_id').value = id;
            document.getElementById('edit_code').value = code;
            // Chuyển về số nguyên/thực cho input number
            document.getElementById('edit_discount').value = parseFloat(discount);
            document.getElementById('edit_quantity').value = quantity;
            document.getElementById('edit_expiry').value = expiry;
            document.getElementById('edit_status').value = status;
        });
    });
</script>