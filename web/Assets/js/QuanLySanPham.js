function editFood() {
    alert("Chức năng sửa sẽ được phát triển sau!");
  }
  
  function deleteFood() {
    const confirmDelete = confirm("Bạn có chắc muốn xóa mục này?");
    if (confirmDelete) {
      alert("Đã xóa thành công!");
    }
  }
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