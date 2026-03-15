function renderStatistics() {
    // Thống kê chính
    const doanhThuThang = 50000000;
    const tongDonHang = 10;
    const tongKhachHang = 15;
  
    document.getElementById("totalRevenue").innerText = doanhThuThang.toLocaleString() + "₫";
    document.getElementById("totalOrders").innerText = tongDonHang;
    document.getElementById("totalCustomers").innerText = tongKhachHang;
  
    // Biểu đồ doanh thu
    const ctx = document.getElementById("revenueChart").getContext("2d");
    new Chart(ctx, {
      type: "bar",
      data: {
        labels: ["T1", "T2", "T3", "T4", "T5", "T6"],
        datasets: [{
          label: "Doanh thu (triệu VND)",
          data: [5, 10, 20, 30, 40, 50],
          backgroundColor: "#007bff"
        }]
      },
      options: {
        responsive: true,
        scales: {
          y: {
            beginAtZero: true,
            ticks: {
              callback: value => value + " triệu"
            }
          }
        }
      }
    });
  
    // Danh sách khách hàng mới
    const customers = ["Nguyễn Văn A", "Trần Thị B", "Lê Văn C"];
    const customerList = document.getElementById("customerListTK");
    customers.forEach(name => {
      const li = document.createElement("li");
      li.textContent = name;
      customerList.appendChild(li);
    });
  
    // Đơn hàng gần đây
    const orders = ["#DH001", "#DH002", "#DH003"];
    const orderList = document.getElementById("orderListTK");
    orders.forEach(order => {
      const li = document.createElement("li");
      li.textContent = order;
      orderList.appendChild(li);
    });
  
    // Doanh thu theo tháng
    const revenues = ["Tháng 4: 10 triệu", "Tháng 5: 20 triệu", "Tháng 6: 20 triệu"];
    const revenueList = document.getElementById("revenueListTK");
    revenues.forEach(rev => {
      const li = document.createElement("li");
      li.textContent = rev;
      revenueList.appendChild(li);
    });
  }
  window.onload = function () {
    renderStatistics?.();
  };
  