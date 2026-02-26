<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Improved Navbar</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    
    <style>
        /* Định nghĩa màu sắc tùy chỉnh */
        :root {
            --primary-color: #ff6347; /* Màu cam đỏ */
            --secondary-color: #34495e; /* Màu xám đậm */
            --white: #ffffff;
        }

        /* 1. NỀN NAVBAR MỚI: Hơi trong suốt và có bóng nhẹ */
        .navbar-custom {
            background-color: rgba(255, 255, 255, 0.95) !important; 
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); 
            transition: all 0.3s ease-in-out;
            padding-top: 0.5rem;
            padding-bottom: 0.5rem;
        }

        /* 2. LOGO: Tối ưu hóa kích thước */
        .navbar-brand img {
            width: 70px; 
            height: 70px; 
            border-radius: 50%; 
            object-fit: cover;
            transition: transform 0.3s;
        }
        .navbar-brand img:hover {
            transform: scale(1.05);
        }

        /* 3. MENU ITEMS: Hiệu ứng hover và font chữ */
        .navbar-nav .nav-link {
            color: var(--secondary-color) !important;
            font-weight: 500;
            margin: 0 8px; 
            padding: 10px 15px;
            border-radius: 8px;
            transition: background-color 0.3s, color 0.3s;
        }

        .navbar-nav .nav-link:hover, .navbar-nav .nav-link.active {
            color: var(--primary-color) !important;
            background-color: rgba(255, 99, 71, 0.1); 
        }
        
        /* 4. TÙY CHỈNH GIỎ HÀNG */
        .cart-icon-container {
            position: relative;
            display: inline-block;
        }
        
        .cart-count {
            position: absolute;
            top: 0px; 
            right: 0px;
            background-color: var(--primary-color);
            color: var(--white);
            border-radius: 50%;
            padding: 2px 6px;
            font-size: 0.75rem;
            line-height: 1;
            font-style: normal;
            border: 1px solid var(--white);
            transform: translate(50%, -50%);
            z-index: 10;
        }

        /* 5. INPUT TÌM KIẾM */
        .form-control[type="search"] {
            border-radius: 25px;
            border-color: #ddd;
        }

        .btn-outline-success {
            border-radius: 25px;
            border-color: var(--primary-color);
            color: var(--primary-color);
        }
        .btn-outline-success:hover {
             background-color: var(--primary-color);
             color: var(--white);
             border-color: var(--primary-color);
        }
    </style>
</head>
<body>
    
<nav class="navbar navbar-expand-lg navbar-light fixed-top navbar-custom">
    <div class="container-fluid container">
        <a class="navbar-brand" href="#">
            <img src="Assets/icon/logo.jpg" alt="Logo" loading="lazy"/>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            
            <ul class="navbar-nav me-auto mb-2 mb-lg-0" style="margin: 0 auto">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="home">Home</a>
                </li>
                
                <li class="nav-item dropdown">
                  <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Category
                  </a>
                  <ul class="dropdown-menu">
                      <c:forEach items = "${listCategory}" var="c">       
                          <li><a class="dropdown-item" href="home?id_category=${c.id}">${c.getName()}</a></li>
                      </c:forEach>    
                  </ul>
                </li>
                
                <c:if test="${user==null}">
                    <li class="nav-item">
                       <a class="nav-link" href="login">Login</a>
                    </li>
                </c:if>
                
                <c:if test="${user!=null}">
                    <c:if test="${user.role == 'admin'}"> 
                        <li class="nav-item">
                        <a class="nav-link" href="admin">Admin</a>
                    </li>
                    
                    </c:if>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                          <i class="fas fa-user-circle me-1"></i> Hi ${sessionScope.shortName}
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="profile">Profile</a></li>
                            <li><a class="dropdown-item" href="my-orders">My order</a></li>
                            <li><a class="dropdown-item" href="logout">Logout</a></li>     
                        </ul>
                    </li>
                </c:if>
            </ul>
            
            <div class="d-flex align-items-center">
                <li class="nav-item list-unstyled me-3">
                    <a class="nav-link p-0" href="
                       <c:if test="${user==null}">login</c:if>
                             <c:if test="${user!=null}">cart</c:if>
                       ">
                        <span class="cart-icon-container">
                               <i class="fas fa-shopping-cart fa-2x text-primary"></i> 
                        <c:if test="${cart.size() > 0}"><span class="cart-count">${0+cart.size()}</span></c:if>
                                    
                        </span>
                    </a>
                </li>
                
                <form class="d-flex ms-auto" role="search" action="home" method="get">
                    <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search" name="keyword" value="${keyword}"/>
                    <button class="btn btn-outline-success" type="submit">Search</button>
                </form>
            </div>
            
        </div>
    </div>
</nav>
</body>
</html>