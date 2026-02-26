<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri ="http://java.sun.com/jsp/jstl/core" prefix = "c" %>

<c:import url="Inc/Header.jsp" />
<c:import url="Inc/Navbar.jsp" />
<c:import url="Inc/Jumbotron.jsp" />
<c:import url="Inc/Body.jsp" />
<c:import url="Inc/Footer.jsp" />

<style>
    /* Nút mở Chat */
    .chatbot-toggler {
        position: fixed;
        bottom: 30px;
        right: 30px;
        border: none;
        height: 50px;
        width: 50px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        background: #724ae8;
        cursor: pointer;
        transition: all 0.2s ease;
        box-shadow: 0 0 20px rgba(0,0,0,0.2);
        z-index: 9999;
    }
    .chatbot-toggler i { color: #fff; font-size: 1.4rem; }
    
    /* Khung Chat */
    .chatbot {
        position: fixed;
        right: 35px;
        bottom: 90px;
        width: 380px;
        background: #fff;
        border-radius: 15px;
        overflow: hidden;
        opacity: 0;
        pointer-events: none;
        transform: scale(0.5);
        transform-origin: bottom right;
        box-shadow: 0 0 20px rgba(0,0,0,0.2);
        transition: all 0.2s ease;
        z-index: 9999;
        font-family: sans-serif;
    }
    .show-chatbot .chatbot { opacity: 1; pointer-events: auto; transform: scale(1); }
    
    /* Header */
    .chatbot header { background: #724ae8; padding: 15px 0; text-align: center; color: #fff; }
    .chatbot header h4 { margin: 0; font-size: 1.1rem; }

    /* Nội dung chat */
    .chatbot .chatbox {
        overflow-y: auto;
        height: 350px;
        padding: 15px 20px 70px;
        background: #f4f7f6;
        margin: 0;
    }
    .chatbot .chatbox li { list-style: none; display: flex; margin-bottom: 15px; }
    
    /* Tin nhắn Bot */
    .chatbox .incoming span {
        width: 32px; height: 32px;
        color: #fff;
        background: #724ae8;
        text-align: center;
        line-height: 32px;
        border-radius: 50%;
        margin-right: 10px;
        align-self: flex-end;
    }
    .chatbox .incoming div.msg-content {
        background: #e9ecef;
        color: #333;
        border-radius: 10px 10px 10px 0;
        padding: 10px 15px;
        max-width: 85%;
        font-size: 0.9rem;
    }
    /* Tin nhắn Khách */
    .chatbox .outgoing { justify-content: flex-end; }
    .chatbox .outgoing div.msg-content {
        background: #724ae8;
        color: #fff;
        border-radius: 10px 10px 0 10px;
        padding: 10px 15px;
        max-width: 80%;
        font-size: 0.9rem;
    }

    /* Input */
    .chatbot .chat-input {
        display: flex; gap: 5px; position: absolute; bottom: 0; width: 100%;
        background: #fff; padding: 10px 20px; border-top: 1px solid #ddd;
    }
    .chat-input textarea {
        height: 45px; width: 100%; border: none; outline: none; resize: none;
        padding: 12px 0; font-size: 0.95rem;
    }
    .chat-input span { align-self: center; color: #724ae8; cursor: pointer; font-size: 1.3rem; }

    /* Sản phẩm gợi ý */
    .bot-product {
        display: flex; gap: 10px; background: #fff; padding: 8px;
        border-radius: 8px; margin-top: 8px; align-items: center;
        text-decoration: none; color: #333; border: 1px solid #ddd; transition: 0.2s;
    }
    .bot-product:hover { background: #fafafa; border-color: #724ae8; }
    .bot-product img { width: 45px; height: 45px; object-fit: cover; border-radius: 5px; }
    .bot-info div { font-weight: bold; font-size: 0.85rem; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; max-width: 180px; }
    .bot-info span { font-size: 0.8rem; color: #e74a3b; font-weight: bold; }
</style>

<button class="chatbot-toggler" onclick="document.body.classList.toggle('show-chatbot')">
    <i class="fas fa-comment"></i>
</button>

<div class="chatbot">
    <header>
        <h4><i class="fas fa-robot me-2"></i>Trợ lý AI</h4>
    </header>
    <ul class="chatbox">
        <li class="chat incoming">
            <span><i class="fas fa-robot"></i></span>
            <div class="msg-content">Chào bạn! Tôi có thể giúp gì? (Tìm sản phẩm, hỏi địa chỉ, phí ship...)</div>
        </li>
    </ul>
    <div class="chat-input">
        <textarea placeholder="Nhập tin nhắn..." required></textarea>
        <span id="send-btn"><i class="fas fa-paper-plane"></i></span>
    </div>
</div>

<script>
    const chatbox = document.querySelector(".chatbox");
    const chatInput = document.querySelector(".chat-input textarea");
    const sendBtn = document.querySelector(".chat-input span");

    // Hàm tạo thẻ tin nhắn HTML
    const createChatLi = (htmlContent, className) => {
        const chatLi = document.createElement("li");
        chatLi.classList.add("chat", className);
        let icon = className === "incoming" ? `<span><i class="fas fa-robot"></i></span>` : "";
        chatLi.innerHTML = icon + `<div class="msg-content">` + htmlContent + `</div>`;
        return chatLi;
    }

    const handleChat = () => {
        const userMsg = chatInput.value.trim();
        if(!userMsg) return;

        // 1. Hiện tin nhắn người dùng
        chatbox.appendChild(createChatLi(userMsg, "outgoing"));
        chatbox.scrollTo(0, chatbox.scrollHeight);
        chatInput.value = "";

        // 2. Hiện hiệu ứng "Đang suy nghĩ..."
        const loadingLi = createChatLi("Đang suy nghĩ...", "incoming");
        chatbox.appendChild(loadingLi);
        chatbox.scrollTo(0, chatbox.scrollHeight);

        // 3. Gọi API Chatbot
        fetch('api-chatbot?message=' + encodeURIComponent(userMsg))
            .then(res => res.json()) // Chuyển phản hồi thành JSON
            .then(data => {
                // --- PHẦN QUAN TRỌNG: XỬ LÝ DỮ LIỆU MỚI ---
                const msgContentDiv = loadingLi.querySelector(".msg-content");
                
                // A. Hiển thị lời nhắn text (reply)
                // Nếu data.reply bị null/undefined thì gán chuỗi rỗng
                let replyText = data.reply ? data.reply : "Xin lỗi, mình không hiểu ý bạn.";
                msgContentDiv.innerHTML = replyText;
                
                // B. Hiển thị danh sách sản phẩm (products) nếu có
                if(data.products && data.products.length > 0) {
                    let html = "";
                    data.products.forEach(p => {
                        // Format giá tiền Việt Nam
                        let price = new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(p.price);
                        
                        html += `
                            <a href="home?id_product=` + p.id + `" class="bot-product">
                                <img src="Assets/images/` + p.image + `" alt="img">
                                <div class="bot-info">
                                    <div>` + p.name + `</div>
                                    <span>` + price + `</span>
                                </div>
                            </a>
                        `;
                    });
                    // Chèn sản phẩm vào bên dưới lời nhắn
                    msgContentDiv.insertAdjacentHTML('beforeend', html);
                }
                
                // Cuộn xuống cuối
                chatbox.scrollTo(0, chatbox.scrollHeight);
            })
            .catch(err => {
                console.log(err); // Xem lỗi trong Console (F12)
                loadingLi.querySelector(".msg-content").innerText = "Lỗi kết nối Server!";
            });
    }

    sendBtn.addEventListener("click", handleChat);
    chatInput.addEventListener("keydown", (e) => {
        if(e.key === "Enter" && !e.shiftKey) {
            e.preventDefault();
            handleChat();
        }
    });
</script>