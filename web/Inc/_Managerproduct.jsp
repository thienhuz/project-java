<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    /* --- CSS STYLE --- */
    :root {
        --primary-gradient: linear-gradient(135deg, #4e73df 0%, #224abe 100%);
        --success-gradient: linear-gradient(135deg, #1cc88a 0%, #13855c 100%);
        --bg-light: #f8f9fc;
    }
    .card-box { background: #ffffff; border-radius: 16px; box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05); padding: 0; margin-top: 25px; overflow: hidden; border: 1px solid #eaecf4; }
    .table thead th { background-color: #f8f9fc; color: #858796; font-weight: 700; text-transform: uppercase; font-size: 0.8rem; padding: 15px 20px; border-bottom: 1px solid #eaecf4; }
    .table tbody td { padding: 15px 20px; vertical-align: middle; color: #5a5c69; border-bottom: 1px solid #f0f0f0; }
    
    /* Ảnh sản phẩm */
    .product-thumb { width: 60px; height: 60px; object-fit: cover; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); border: 1px solid #eaecf4; background-color: #f8f9fc; }

    .price-tag { font-weight: 700; color: #4e73df; font-size: 0.95rem; }
    .stock-badge { padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 600; }
    .stock-in { background-color: #e6fffa; color: #1cc88a; border: 1px solid #b2f5ea; }
    .stock-low { background-color: #fff5f5; color: #e74a3b; border: 1px solid #fed7d7; }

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
                    <h3 class="fw-bold text-dark m-0">Product Management</h3>
                    <p class="text-muted small mb-0">Quản lý kho hàng và sản phẩm</p>
                </div>
                
                <div class="d-flex align-items-center gap-3">
                    <form action="manager-products" method="GET" class="d-flex position-relative">
                        <input class="form-control" type="search" name="search" placeholder="Tìm tên sản phẩm..." 
                               value="${searchKeyword}" style="border-radius: 50px; padding-left: 20px; width: 250px; height: 40px;">
                        
                        <button class="btn btn-primary position-absolute end-0 top-0 bottom-0 rounded-pill px-3 m-1 d-flex align-items-center justify-content-center" 
                                type="submit" style="height: 32px; margin-top: 4px!important;">
                            <i class="fas fa-search me-2"></i> Search
                        </button>
                    </form>

                    <button type="button" class="btn btn-success btn-add-new text-white" data-bs-toggle="modal" data-bs-target="#addProductModal">
                        <i class="fas fa-plus-circle me-2"></i> Add New Product
                    </button>
                </div>
            </div>

            <div class="card-box">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th scope="col" width="5%">ID</th>
                                <th scope="col" width="10%">Image</th> 
                                <th scope="col" width="25%">Product Name</th>
                                <th scope="col">Category</th>
                                <th scope="col">Price</th>
                                <th scope="col">Stock</th>
                                <th scope="col" class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${listProduct}" var="p">
                                <tr>
                                    <td><span class="text-muted fw-bold">#${p.getId()}</span></td>
                                    
                                    <td>
                                        <img src="Assets/images/${p.getImage()}"
                                             class="product-thumb" 
                                             alt="Img"
                                             onerror="this.onerror=null; this.src='https://via.placeholder.com/60/eaecf4/858796?text=No+Img'">
                                    </td>
                                    
                                    <td>
                                        <div class="fw-bold text-dark">${p.getName()}</div>
                                        <div class="small text-muted text-truncate" style="max-width: 250px;">
                                            ${p.getDescription()}
                                        </div>
                                    </td>
                                    <td><span class="badge bg-light text-dark border">Cat ID: ${p.getId_category()}</span></td>
                                    <td><span class="price-tag"><fmt:formatNumber value="${p.getPrice()}" type="number" pattern="#,###"/> đ</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${p.getQuantity() > 10}">
                                                <span class="stock-badge stock-in">Còn hàng (${p.getQuantity()})</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="stock-badge stock-low">Sắp hết (${p.getQuantity()})</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center">
                                        <button type="button" class="btn btn-light btn-sm rounded-circle mx-1 text-primary shadow-sm"
                                                data-bs-toggle="modal" 
                                                data-bs-target="#editProductModal"
                                                data-id="${p.getId()}"
                                                data-name="${p.getName()}"
                                                data-image="${p.getImage()}"
                                                data-price="${p.getPrice()}"
                                                data-quantity="${p.getQuantity()}"
                                                data-category="${p.getId_category()}"
                                                data-description="${p.getDescription()}">
                                            <i class="fas fa-pen">Edit</i>
                                        </button>
                                        <a href="delete-product?id=${p.getId()}" 
                                           class="btn btn-light btn-sm rounded-circle mx-1 text-danger shadow-sm" 
                                           onclick="return confirm('Are you sure you want to delete product: ${p.getName()}?');">
                                            <i class="fas fa-trash">Delete</i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty listProduct}">
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="fas fa-box-open fa-3x mb-3"></i><br>
                                        Không tìm thấy sản phẩm nào phù hợp với từ khóa "${searchKeyword}"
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

<div class="modal fade" id="addProductModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <form action="manager-products" method="POST">
          <input type="hidden" name="action" value="add">
          <div class="modal-header" style="border-bottom: 2px solid #1cc88a;">
            <h5 class="modal-title text-success"><i class="fas fa-box-open me-2"></i>Thêm Sản Phẩm</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            <div class="mb-3">
                <label class="form-label-custom">Tên sản phẩm</label>
                <div class="input-wrapper">
                    <i class="fas fa-tag"></i>
                    <input type="text" name="name" class="form-control" placeholder="Nhập tên sản phẩm..." required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Link Hình ảnh (URL)</label>
                <div class="input-wrapper">
                    <i class="fas fa-image"></i>
                    <input type="text" name="image" class="form-control" placeholder="https://..." required>
                </div>
            </div>
            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Giá tiền</label>
                    <div class="input-wrapper">
                        <i class="fas fa-dollar-sign"></i>
                        <input type="number" name="price" class="form-control" placeholder="0" required>
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số lượng</label>
                    <div class="input-wrapper">
                        <i class="fas fa-layer-group"></i>
                        <input type="number" name="quantity" class="form-control" placeholder="0" required>
                    </div>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Category ID</label>
                <div class="input-wrapper">
                    <i class="fas fa-list-ol"></i>
                    <input type="number" name="category" class="form-control" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Mô tả chi tiết</label>
                <div class="input-wrapper">
                    <i class="fas fa-align-left" style="top: 20px;"></i>
                    <textarea name="description" class="form-control" rows="3" style="height: auto; padding-top: 15px;"></textarea>
                </div>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Hủy bỏ</button>
            <button type="submit" class="btn btn-save text-white" style="background: var(--success-gradient);">Lưu Sản Phẩm</button>
          </div>
      </form>
    </div>
  </div>
</div>

<div class="modal fade" id="editProductModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <form action="manager-products" method="POST">
          <input type="hidden" name="action" value="edit">
          <input type="hidden" name="id" id="edit_id"> 
          <div class="modal-header" style="border-bottom: 2px solid #4e73df;">
            <h5 class="modal-title text-primary"><i class="fas fa-edit me-2"></i>Chỉnh Sửa Sản Phẩm</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            <div class="mb-3">
                <label class="form-label-custom">Tên sản phẩm</label>
                <div class="input-wrapper">
                    <i class="fas fa-tag"></i>
                    <input type="text" name="name" id="edit_name" class="form-control" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Link Hình ảnh</label>
                <div class="input-wrapper">
                    <i class="fas fa-image"></i>
                    <input type="text" name="image" id="edit_image" class="form-control" required>
                </div>
            </div>
            <div class="row">
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Giá tiền</label>
                    <div class="input-wrapper">
                        <i class="fas fa-dollar-sign"></i>
                        <input type="number" name="price" id="edit_price" class="form-control" required>
                    </div>
                </div>
                <div class="col-6 mb-3">
                    <label class="form-label-custom">Số lượng</label>
                    <div class="input-wrapper">
                        <i class="fas fa-layer-group"></i>
                        <input type="number" name="quantity" id="edit_quantity" class="form-control" required>
                    </div>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Category ID</label>
                <div class="input-wrapper">
                    <i class="fas fa-list-ol"></i>
                    <input type="number" name="category" id="edit_category" class="form-control" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label-custom">Mô tả</label>
                <div class="input-wrapper">
                    <i class="fas fa-align-left" style="top: 20px;"></i>
                    <textarea name="description" id="edit_description" class="form-control" rows="3" style="height: auto; padding-top: 15px;"></textarea>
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
        var modals = document.querySelectorAll('.modal');
        modals.forEach(function(modal) {
            document.body.appendChild(modal);
        });

        var editModal = document.getElementById('editProductModal');
        editModal.addEventListener('show.bs.modal', function (event) {
            var button = event.relatedTarget;
            
            var id = button.getAttribute('data-id');
            var name = button.getAttribute('data-name');
            var image = button.getAttribute('data-image');
            var price = button.getAttribute('data-price');
            var quantity = button.getAttribute('data-quantity');
            var category = button.getAttribute('data-category');
            var description = button.getAttribute('data-description');

            document.getElementById('edit_id').value = id;
            document.getElementById('edit_name').value = name;
            document.getElementById('edit_image').value = image;
            document.getElementById('edit_price').value = price;
            document.getElementById('edit_quantity').value = quantity;
            document.getElementById('edit_category').value = category;
            document.getElementById('edit_description').value = description;
        });
    });
</script>