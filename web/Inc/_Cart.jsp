<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thanh toán</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css"> 
        
        <style>
            .qty-control {
                display: flex;
                align-items: center;
                gap: 8px;
                margin-top: 5px;
            }
            .qty-btn {
                background: #f8f9fa;
                border: 1px solid #ced4da;
                width: 28px;
                height: 28px;
                border-radius: 4px;
                cursor: pointer;
                font-weight: bold;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #333;
                transition: 0.2s;
                padding: 0;
            }
            .qty-btn:hover {
                background: #e2e6ea;
            }
            .qty-value {
                font-weight: 600;
                min-width: 20px;
                text-align: center;
            }
            .qty-form {
                display: inline-block;
                margin: 0;
            }
        </style>
    </head>
    <body>
        <main class="checkout-container">
            <div class="container">
                <div class="checkout-content">
                    <div class="checkout-left">
                        <div class="section-header">
                            <h2>Shop Gia Dụng-theme</h2>
                        </div>

                        <div class="customer-info">
                            <h3>Thông tin nhận hàng</h3>
                            
                            <form id="checkout-form" action="checkout" method="POST">
                                <div class="form-group">
                                    <input type="email" value="${sessionScope.user != null ? sessionScope.user.email : ''}" id="email" name="email" placeholder="Email" required>
                                </div>

                                <div class="form-group">
                                    <input type="text" id="fullName" value="${sessionScope.user != null ? sessionScope.user.name : ''}" name="fullName" placeholder="Họ và tên" required>
                                </div>

                                <div class="form-group phone-group">
                                    <input type="tel" id="phone" value="${sessionScope.user != null ? sessionScope.user.phone : ''}" name="phone" placeholder="Số điện thoại" required>
                                </div>

                                <div class="form-group mb-3">
                                    <label class="form-label fw-bold small text-uppercase text-muted">Địa chỉ nhận hàng</label>
                                    <div class="mt-2">
                                        <input value="${userAddress != null ? userAddress.addressDetail : ''}" type="text" class="form-control" name="address_detail" placeholder="Số nhà, tên đường..." required>
                                    </div>
                                    <div class="mt-2">
                                        <input value="${userAddress != null ? userAddress.city : ''}" type="text" class="form-control" name="address_detail" placeholder="Tỉnh, thành phố..." required>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <textarea id="notes" name="notes" placeholder="Ghi chú (tùy chọn)" rows="3"></textarea>
                                </div>
                            </form>
                        </div>

                        <div class="shipping-method">
                            <h3>Vận chuyển</h3>
                            <div class="shipping-option">
                                <div class="shipping-info">
                                    <span class="shipping-text">Vui lòng nhập thông tin giao hàng</span>
                                </div>
                            </div>
                        </div>

                        <div class="payment-method">
                            <h3>Thanh toán</h3>
                            <div class="payment-option">
                                <input type="radio" id="cod" name="payment" value="cod" checked>
                                <label for="cod">Thanh toán khi giao hàng (COD)</label>
                                <span class="payment-icon">💵</span>
                            </div>
                        </div>
                    </div>

                    <div class="checkout-right">
                        <div class="order-summary">
                            <c:set var="totalItemsCount" value="0"/>
                            <c:if test="${sessionScope.cart != null}">
                                <c:forEach items="${sessionScope.cart}" var="p">
                                    <c:set var="totalItemsCount" value="${totalItemsCount + p.getQuantity()}"/>
                                </c:forEach>
                            </c:if>

                            <h3>Đơn hàng ${sessionScope.cart != null ? sessionScope.cart.size() : 0} sản phẩm</h3>

                            <div class="order-items" id="order-items">
                                <c:set var="subtotal" value="0"/>
                                <c:choose>
                                    <c:when test="${!empty sessionScope.cart}">
                                        <c:forEach items="${sessionScope.cart}" var="p">
                                            <c:set var="itemTotal" value="${p.getPrice() * p.getQuantity()}"/>
                                            <c:set var="subtotal" value="${subtotal + itemTotal}"/>

                                            <div class="order-item">
                                                <img src="Assets/images/${p.getImage()}" alt="${p.getName()}" class="item-image" style="width:50px; height:50px; object-fit:cover;">
                                                <div class="item-details">
                                                    <div class="item-name">${p.getName()}</div>
                                                    
                                                    <div class="qty-control">
                                                        <form action="cart" method="POST" class="qty-form">
                                                            <input type="hidden" name="action" value="update">
                                                            <input type="hidden" name="id_product" value="${p.getId()}">
                                                            <input type="hidden" name="quantity" value="${p.getQuantity() - 1}">
                                                            <button type="submit" class="qty-btn" title="Giảm">-</button>
                                                        </form>

                                                        <span class="qty-value">${p.getQuantity()}</span>

                                                        <form action="cart" method="POST" class="qty-form">
                                                            <input type="hidden" name="action" value="update">
                                                            <input type="hidden" name="id_product" value="${p.getId()}">
                                                            <input type="hidden" name="quantity" value="${p.getQuantity() + 1}">
                                                            <button type="submit" class="qty-btn" title="Tăng">+</button>
                                                        </form>
                                                    </div>
                                                    <div class="item-price" style="margin-top:5px; font-size: 0.9em; color:#666;">
                                                        <fmt:formatNumber value="${p.getPrice()}" type="number"/>đ / cái
                                                    </div>
                                                </div>
                                                
                                                <div class="item-quantity-price">
                                                    <div class="item-total">
                                                        <fmt:formatNumber value="${itemTotal}" type="number"/>đ
                                                    </div>
                                                    <form action="cart" method="post" class="remove-form" style="display:inline;">
                                                        <input type="hidden" name="action" value="delete"/>
                                                        <input type="hidden" name="id_product" value="${p.getId()}"/>
                                                        <button type="submit" class="remove-item-btn" title="Xóa sản phẩm">
                                                            <i class="fas fa-times-circle"></i>
                                                        </button>
                                                    </form>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <p style="text-align: center; color: #777; padding: 20px;">Giỏ hàng của bạn đang trống.</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <c:set var="SHIPPING_FEE" value="30000"/>
                            
                            <div class="mb-3">
                                <label class="fw-bold mb-1">Mã giảm giá</label>
                                <form action="apply-voucher" method="POST" class="d-flex gap-2" style="display:flex; gap:5px;">
                                    <input type="text" name="voucherCode" class="form-control" placeholder="Nhập mã voucher (VD: GIAM50K)" required>
                                    <button type="submit" class="btn btn-dark" style="background:#333; color:#fff;">Áp dụng</button>
                                </form>
                                <c:if test="${not empty sessionScope.voucherMsg}">
                                    <div class="alert alert-${sessionScope.voucherType} mt-2 p-2 small">
                                        ${sessionScope.voucherMsg}
                                        <% request.getSession().removeAttribute("voucherMsg");%> 
                                    </div>
                                </c:if>
                            </div>

                            <div class="checkout-summary">
                                <div class="summary-row" style="display:flex; justify-content:space-between; margin-bottom:5px;">
                                    <span>Tạm tính</span>
                                    <span><fmt:formatNumber value="${subtotal}" type="number"/>đ</span>
                                </div>

                                <div class="summary-row" style="display:flex; justify-content:space-between; margin-bottom:5px;">
                                    <span>Phí vận chuyển</span>
                                    <span id="shipping-fee">
                                        <c:choose>
                                            <c:when test="${!empty sessionScope.cart}">
                                                <fmt:formatNumber value="${SHIPPING_FEE}" type="number"/>đ
                                            </c:when>
                                            <c:otherwise>0đ</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>

                                <c:if test="${not empty sessionScope.appliedVoucher}">
                                    <div class="summary-row text-success" style="display:flex; justify-content:space-between; margin-bottom:5px; color:green;">
                                        <span>Voucher (${sessionScope.appliedVoucher.code})</span>
                                        <span>- <fmt:formatNumber value="${sessionScope.appliedVoucher.discountAmount}" type="number"/>đ</span>
                                    </div>
                                </c:if>

                                <hr>

                                <div class="total-row total-final" style="display:flex; justify-content:space-between; font-weight:bold; font-size:1.2em; margin-top:10px;">
                                    <span>Tổng cộng</span>
                                    <span id="total-amount" style="color:#d9534f;">
                                        <c:set var="discount" value="${sessionScope.appliedVoucher != null ? sessionScope.appliedVoucher.discountAmount : 0}" />
                                        <c:set var="finalTotal" value="${subtotal + (sessionScope.cart != null ? SHIPPING_FEE : 0) -    discount}" />
                                        <c:if test="${finalTotal < 0}"><c:set var="finalTotal" value="0"/></c:if>
                                        <fmt:formatNumber value="${finalTotal}" type="number"/>đ
                                    </span>
                                </div>
                            </div>

                            <div class="checkout-actions">
                                <a href="home" class="back-to-cart">‹ Quay về cửa hàng</a>
                                <button href="my-orders" type="button" class="place-order-btn" id="place-order" onclick="triggerSubmit()">ĐẶT HÀNG</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        
       <c:set var="cartSize" value="${sessionScope.cart != null ? sessionScope.cart.size() : 0}" />

        <script>
            function triggerSubmit() {
                // BƯỚC 2: Lấy giá trị từ biến JSTL ở trên vào Javascript
                var cartCount = ${cartSize}; 

                // KIỂM TRA: Nếu giỏ hàng rỗng
                if (cartCount === 0) {
                    // Hiện thông báo
                    alert("Đơn hàng rỗng! Bạn hãy chọn hàng sau đó quay về nhé.");
                    // Chuyển về trang home
                    window.location.href = "home";
                    return; // Dừng lại, không thực hiện lệnh bên dưới
                }

                // NẾU CÓ HÀNG: Tiếp tục xử lý gửi form
                var form = document.getElementById("checkout-form");
                if (form.checkValidity()) {
                    form.submit(); 
                    // Lưu ý: Sau khi submit, Servlet 'checkout' sẽ xử lý lưu đơn 
                    // và Servlet đó sẽ chịu trách nhiệm chuyển hướng sang 'my-orders'.
                } else {
                    form.reportValidity();
                }
            }
        </script>
    </body>
</html>