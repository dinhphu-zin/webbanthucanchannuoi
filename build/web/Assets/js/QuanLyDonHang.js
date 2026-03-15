const orders = [
    { id: 1, customer: "Nguyễn Văn A", product: "Cám Heo", quantity: 10, status: "Hoàn thành" },
    { id: 2, customer: "Trần Thị B", product: "Thức ăn Gà", quantity: 5, status: "Đang xử lý" },
    { id: 3, customer: "Trương Đình Phú", product: "Bột Tôm", quantity: 3, status: "Đang xử lý" },
    { id: 4, customer: "Nguyễn Diệu Hằng", product: "Thức ăn Vịt", quantity: 6, status: "Hoàn thành" }
  ];
  
  function renderOrders() {
    const list = document.getElementById("orderList");
    list.innerHTML = "";
  
    orders.forEach((order, index) => {
      const card = document.createElement("div");
      card.className = "order-card";
      card.innerHTML = `
        <h4>${order.customer}</h4>
        <p><strong>Sản phẩm:</strong> ${order.product}</p>
        <p><strong>Số lượng:</strong> ${order.quantity}</p>
        <p><strong>Trạng thái:</strong> ${order.status}</p>
        <button class="edit" onclick="editOrder(${index})">Sửa</button>
        <button class="delete" onclick="deleteOrder(${index})">Xóa</button>
      `;
      list.appendChild(card);
    });
  }
  
  function showAddOrderForm() {
    document.getElementById("orderFormModal").style.display = "block";
  }
  
  function closeForm() {
    document.getElementById("orderFormModal").style.display = "none";
  }
  
  function addOrder() {
    const customer = document.getElementById("customerName").value;
    const product = document.getElementById("product").value;
    const quantity = parseInt(document.getElementById("quantity").value);
    const status = document.getElementById("status").value;
  
    if (!customer || !product || !quantity || !status) {
      alert("Vui lòng nhập đầy đủ thông tin.");
      return;
    }
  
    orders.push({ id: Date.now(), customer, product, quantity, status });
    renderOrders();
    closeForm();
  }
  
  function deleteOrder(index) {
    if (confirm("Bạn chắc chắn muốn xóa đơn hàng này?")) {
      orders.splice(index, 1);
      renderOrders();
    }
  }
  
  function editOrder(index) {
    alert("Chức năng sửa sẽ được cập nhật sau!");
  }
  
  window.onload = renderOrders;
  