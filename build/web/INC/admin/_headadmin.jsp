<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Model Warehouse</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>

    <style>
        body {
            background-color: #f8f9fc;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        /* Cấu trúc Layout chính */
        .admin-wrapper {
            display: flex;
            min-height: 100vh; /* Full chiều cao màn hình */
        }

        /* Cột Trái (Sidebar) */
        .sidebar-container {
            width: 260px; /* Chiều rộng cố định */
            flex-shrink: 0; /* Không bị co lại */
            background: white;
            border-right: 1px solid #e3e6f0;
        }

        /* Cột Phải (Header + Nội dung) */
        .main-content-wrapper {
            flex-grow: 1; /* Chiếm hết phần còn lại */
            display: flex;
            flex-direction: column;
            min-width: 0; /* Tránh vỡ layout khi table quá dài */
        }

        /* Nội dung thay đổi (Dashboard, Table...) */
        .page-content {
            padding: 20px;
            flex-grow: 1;
        }
    </style>
</head>