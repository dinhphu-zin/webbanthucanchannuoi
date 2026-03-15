// let customers = [
//   { fullName: "Nguyễn Văn A", phone: "0901234567", address: "Hà Nội" },
//   { fullName: "Trần Thị B", phone: "0912345678", address: "Hồ Chí Minh" },
//   { fullName: "Phạm Quang C", phone: "0923456789", address: "Đà Nẵng" }
// ];

// function displayCustomers() {
//   const customerList = document.getElementById('customerList');
//   customerList.innerHTML = ''; // Xóa danh sách cũ trước khi hiển thị lại

//   customers.forEach((customer, index) => {
//     const row = document.createElement('tr');
//     row.innerHTML = `
//       <td>${customer.fullName}</td>
//       <td>${customer.phone}</td>
//       <td>${customer.address}</td>
//       <td>
//         <button onclick="deleteCustomer(${index})">Xóa</button>
//         <button onclick="editCustomer(${index})">Sửa</button>
//       </td>
//     `;
//     customerList.appendChild(row);
//   });  
// }

// function showAddCustomerForm() {
//   document.getElementById('customerFormModal').style.display = 'block';
//   document.getElementById('formTitle').innerText = "Thêm Khách Hàng";

//   // Xóa dữ liệu cũ trên form
//   document.getElementById('customerFullName').value = '';
//   document.getElementById('customerPhone').value = '';
//   document.getElementById('customerAddress').value = '';

//   // Gắn lại sự kiện Lưu cho thêm mới
//   document.getElementById('saveButton').onclick = function () {
//     addCustomer();
//     closeCustomerForm();
//   };
// }

// function closeCustomerForm() {
//   document.getElementById('customerFormModal').style.display = 'none';
// }

// function deleteCustomer(index) {
//   customers.splice(index, 1);
//   displayCustomers();
// }

// function addCustomer() {
//   const fullName = document.getElementById('customerFullName').value;
//   const phone = document.getElementById('customerPhone').value;
//   const address = document.getElementById('customerAddress').value;

//   if (!fullName || !phone || !address) {
//     alert("Vui lòng nhập đủ thông tin.");
//     return;
//   }

//   const newCustomer = { fullName, phone, address };
//   customers.push(newCustomer);

//   // Clear form input fields
//   document.getElementById('customerFullName').value = '';
//   document.getElementById('customerPhone').value = '';
//   document.getElementById('customerAddress').value = '';

//   displayCustomers();
// }
// // Hiển thị danh sách khách hàng mẫu khi trang được tải
// window.onload = function() {
//   displayCustomers();
// }

// function editCustomer(index) {
//   const customer = customers[index];

//   document.getElementById('formTitle').innerText = "Sửa Khách Hàng";
//   document.getElementById('customerFullName').value = customer.fullName;
//   document.getElementById('customerPhone').value = customer.phone;
//   document.getElementById('customerAddress').value = customer.address;

//   document.getElementById('customerFormModal').style.display = 'block';

//   document.getElementById('saveButton').onclick = function () {
//     customers[index] = {
//       fullName: document.getElementById('customerFullName').value,
//       phone: document.getElementById('customerPhone').value,
//       address: document.getElementById('customerAddress').value
//     };
//     displayCustomers();
//     closeCustomerForm();
//   };
// }


