// Khi vào trang sẽ tự động load dữ liệu mẫu
document.addEventListener("DOMContentLoaded", function() {
    // Giả lập số liệu
    document.getElementById('food-count').innerText = 5;
    document.getElementById('order-count').innerText = 10;
    document.getElementById('customer-count').innerText = 15;
    document.getElementById('revenue').innerText = "50,000,000₫";

    // Vẽ biểu đồ doanh thu
    const ctx = document.getElementById('salesChart').getContext('2d');
    const salesChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5'],
            datasets: [{
                label: 'Doanh thu (VNĐ)',
                data: [20000000, 30000000, 25000000, 40000000, 35000000],
                backgroundColor: '#4CAF50'
            }]
        },
        options: {
            responsive: true,
            scales: {
                y: {
                    beginAtZero: true
                }
            }
        }
    });
});
// Tìm kiếm (giả lập)
function search() {
    const keyword = document.getElementById('searchInput').value;
    alert("Bạn vừa tìm kiếm: " + keyword);
}
// Mở/đóng chat AI
function toggleAI() {
    const chatbox = document.getElementById('aiChatbox');
    if (chatbox.style.display === "none" || chatbox.style.display === "") {
        chatbox.style.display = "flex";
    } else {
        chatbox.style.display = "none";
    }
}

// Gửi tin nhắn chat
function sendMessage() {
    const input = document.getElementById('chatInput');
    const message = input.value.trim();
    if (message !== "") {
        const chatMessages = document.getElementById('chatMessages');
        const userMsg = document.createElement('p');
        userMsg.textContent = "Bạn: " + message;
        chatMessages.appendChild(userMsg);

        // Giả lập trả lời
        setTimeout(() => {
            const botReply = document.createElement('p');
            botReply.textContent = "AI: Cảm ơn bạn đã hỏi. Chúng tôi sẽ trả lời sớm!";
            chatMessages.appendChild(botReply);
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }, 500);

        input.value = "";
    }
}
