document.addEventListener('DOMContentLoaded', function() {
    const sign_in_btn = document.querySelector("#sign-in-btn");
    const sign_up_btn = document.querySelector("#sign-up-btn");
    const container = document.querySelector("#login-wrapper");
    
    if (!sign_up_btn || !sign_in_btn || !container) {
        console.error("LỖI JS: Không tìm thấy 1 trong các phần tử HTML (sign-up-btn, sign-in-btn, hoặc login-wrapper).");
        return; 
    }

    sign_up_btn.addEventListener("click", () => {
        container.classList.add("sign-up-mode");
        console.log("Class sign-up-mode đã được thêm.");
    });

    sign_in_btn.addEventListener("click", () => {
        container.classList.remove("sign-up-mode");
        console.log("Class sign-up-mode đã được xóa.");
    });
});