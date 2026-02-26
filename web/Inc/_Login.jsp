<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<link rel="stylesheet" href="Assets/css/bootstrap.min.css"/>
<link rel="stylesheet" href="Assets/css/login.css"/> 

<div id="login-wrapper" class="container">
    <div class="forms-container">
        <div class="signin-signup">
            
            <form action="login" method = "post" class="sign-in-form">
                <h2 class="title">Sign in</h2>
                
            <div class="link-danger mt-3">${error_login}</div>
                <div class="input-field">
                    <i class="fas fa-user"></i>
                    <input type="text" name="emailphone" placeholder="Username" required/>
                </div>
                <div class="input-field">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Password" required/>
                </div>
                <input type="submit" value="Login" class="btn solid" />
                <p class="social-text">Or Sign in with social platforms</p>
                <a href ="home">Back home</a>
                </form>

            <form action="login" method="post" class="sign-up-form">
                <h2 class="title">Sign up</h2>
                
                <div class="link-danger mt-3">${user_exist}</div> 
                
                <div class="input-field">
                    <i class="fas fa-user"></i>
                    <input type="text" name="name" placeholder="Name" required/> 
                </div>

                <div class="input-field">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Email" required/>
                </div>
                <div class="link-danger mt-3">${err_email}</div>

                <div class="input-field">
                    <i class="fas fa-phone"></i>
                    <input type="text" name="phone" placeholder="Phone" required/>
                </div>
                <div class="link-danger mt-3">${err_phone}</div>

                <div class="input-field">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Password" required/>
                </div>
                
                <div class="input-field">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="repassword" placeholder="Confirm Password" required/>
                </div>
                <div class="link-danger mt-3">${err_repassword}</div>

                <input type="submit" class="btn" value="Sign up" />
                <p class="social-text">Or Sign up with social platforms</p>
                
                </form>
        </div>
    </div>

    <div class="panels-container">
        <div class="panel left-panel">
            <div class="content">
                <h3>New here ?</h3>
                <p>
                    Lorem ipsum dolor sit amet consectetur adipisicing elit. Nostrum
                    laboriosam ad deleniti.
                </p>
                <button class="btn transparent" id="sign-up-btn">
                    Sign up
                </button>
            </div>
            <img src="https://i.ibb.co/6HXL6q1/Privacy-policy-rafiki.png" class="image" alt="" />
        </div>
        <div class="panel right-panel">
            <div class="content">
                <h3>One of us ?</h3>
                <p>
                    Lorem ipsum dolor sit amet consectetur adipisicing elit. Nostrum
                    laboriosam ad deleniti.
                </p>
                <button class="btn transparent" id="sign-in-btn">
                    Sign in
                </button>
            </div>
            <img src="https://i.ibb.co/nP8H853/Mobile-login-rafiki.png" class="image" alt="" />
        </div>
    </div>
</div>

<script>
    const sign_in_btn = document.querySelector("#sign-in-btn");
    const sign_up_btn = document.querySelector("#sign-up-btn");
    const container = document.querySelector("#login-wrapper");
    
    // Lấy giá trị của cờ session để kiểm tra lỗi đăng ký
    const showSignUpMode = '<%= session.getAttribute("showSignUpMode") %>';
    
    // Nếu có lỗi đăng ký (được đặt trong Servlet), tự động chuyển sang mode Đăng ký
    if (showSignUpMode === 'true') {
        if (container) {
            container.classList.add("sign-up-mode");
        }
    }

    if (sign_up_btn && container) {
        sign_up_btn.addEventListener("click", () => {
            container.classList.add("sign-up-mode");
        });
    }

    if (sign_in_btn && container) {
        sign_in_btn.addEventListener("click", () => {
            container.classList.remove("sign-up-mode");
        });
    }
</script>