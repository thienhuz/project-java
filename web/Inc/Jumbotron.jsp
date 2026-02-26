<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<div class="container my-4">
    <div class="jumbotron-image-container" style="
            height: 400px;
            position: relative; /* Rất quan trọng để định vị ảnh và chữ */
            overflow: hidden;
            text-align: center;
        ">
        
        <img 
            src="<%= request.getContextPath() %>/Assets/images/banner.jpg" 
            class="jumbotron-img" 
            alt="Banner Đồ Gia Dụng Hiện Đại"
        />

        <div class="mask" style="
            background-color: rgba(0, 0, 0, 0.6);
            position: absolute; 
            top: 0; 
            left: 0; 
            width: 100%; 
            height: 100%; 
            z-index: 2; /* Đảm bảo Mask nằm trên ảnh */
        ">
            <div class="d-flex justify-content-center align-items-center h-100">
                <div class="text-white" style="z-index: 3;"> <h1 class="mb-3">Nâng Tầm Không Gian Sống</h1>
                    <h4 class="mb-3">Khám phá đồ gia dụng tiện ích cho mọi gia đình</h4>
                    <a data-mdb-ripple-init class="btn btn-outline-light btn-lg" href="login" role="button">Khám Phá Ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>