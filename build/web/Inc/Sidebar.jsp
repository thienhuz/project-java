<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="d-flex flex-column flex-shrink-0 p-3 text-white sidebar" id="sidebar">
    <div class="d-flex align-items-center justify-content-between mb-3 mb-md-0 me-md-auto text-white text-decoration-none w-100">
        <a href="admin" class="d-flex align-items-center text-white text-decoration-none">
            <i class="bi bi-bootstrap-fill fs-4 me-2"></i>
            <span class="fs-4 fw-bold logo-text">Admin</span>
        </a>
        
    </div>
    
    <hr>
    
    <ul class="nav nav-pills flex-column mb-auto">
        <li class="nav-item">
            <a href="home" class="nav-link active" aria-current="page">
                <i class="bi bi-house-door me-2 fs-5"></i>
                <span>Home</span>
            </a>
        </li>
        <li>
            <a href="manager-users" class="nav-link text-white">
                <i class="bi bi-speedometer2 me-2 fs-5"></i>
                <span>Manager Users</span>
            </a>
        </li>
        <li>
            <a href="manager-products" class="nav-link text-white">
                <i class="bi bi-table me-2 fs-5"></i>
                <span>Manager Product</span>
            </a>
        </li>
        <li>
    <a href="manager-vouchers" class="nav-link text-white">
        <i class="bi bi-ticket-perforated me-2 fs-5"></i>
        <span>Manager Voucher</span>
    </a>
</li>
<li>
            <a href="manager-orders" class="nav-link text-white">
                <i class="bi bi-table me-2 fs-5"></i>
                <span>Manager Order</span>
            </a>
        </li>
        <a class="nav-link" href="revenue-report">
    <i class="fas fa-chart-line"></i>
    <span>Thống kê doanh thu</span>
</a>
        
        
    </ul>
    
    <hr>
    
    <div class="dropdown">
        <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle justify-content-center" id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
            <img src="Assets/images/admin.jpg" alt="" width="32" height="32" class="rounded-circle me-2">
            <strong>${user.getName()}</strong>
        </a>
        <ul class="dropdown-menu dropdown-menu-dark text-small shadow" aria-labelledby="dropdownUser1">
            <li><a class="dropdown-item" href="profile">Profile</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="logout">Sign out</a></li>
        </ul>
    </div>
</div>