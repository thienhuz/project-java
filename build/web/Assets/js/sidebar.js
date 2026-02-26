document.addEventListener("DOMContentLoaded", function() {
    const sidebar = document.getElementById('sidebar');
    const toggleBtn = document.getElementById('sidebarToggle');
    
    // Xử lý sự kiện click
    toggleBtn.addEventListener('click', function() {
        sidebar.classList.toggle('collapsed');
        
        // (Tùy chọn) Xử lý phần nội dung chính (Main Content)
        // Nếu bạn có một div chứa nội dung bên phải, hãy uncomment dòng dưới:
        // document.getElementById('main-content').style.marginLeft = 
        //     sidebar.classList.contains('collapsed') ? '80px' : '280px';
    });
});