<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Hoặc: <%@ taglib prefix="c" uri="jakarta.tags.core" %> (cho Spring Boot 3+) --%>

<%-- ========= PHẦN CSS ĐƯỢC THÊM VÀO ========== --%>
<style>

    <%--css cua tim kiem--%>
    /* 1. RESET & BASIC */
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Inter', sans-serif; }
    body { background-color: #fff; color: #111; }
    a { text-decoration: none; color: inherit; }

    .container {
        max-width: 1240px; /* Rộng hơn chút để chứa đủ 4 cột */
        margin: 0 auto;
        padding: 20px;
    }

    /* 2. FILTER BAR (Thanh lọc trên cùng) */
    .filter-bar {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 24px;
        flex-wrap: wrap;
    }

    .filter-btn {
        display: flex;
        align-items: center;
        gap: 8px;
        background-color: #f3f4f6; /* Màu xám nhạt nền nút */
        border: none;
        padding: 10px 16px;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        color: #374151;
        cursor: pointer;
        transition: 0.2s;
    }
    .filter-btn i.fa-chevron-down { font-size: 12px; color: #9ca3af; margin-left: auto; }
    .filter-btn i.icon-left { color: #e01e7a; } /* Icon màu hồng */
    .filter-btn:hover { background-color: #e5e7eb; }

    .reset-filter {
        color: #0056b3;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        margin-left: 10px;
    }

    /* 3. TITLE & TABS */
    .search-title {
        font-size: 24px;
        font-weight: 700;
        margin-bottom: 20px;
        color: #111;
    }

    .status-tabs {
        display: flex;
        gap: 24px;
        border-bottom: 1px solid #e5e7eb;
        margin-bottom: 30px;
        overflow-x: auto;
    }
    .tab-item {
        padding-bottom: 12px;
        font-size: 14px;
        font-weight: 600;
        color: #6b7280;
        cursor: pointer;
        white-space: nowrap;
        position: relative;
    }
    .tab-item.active {
        color: #111;
    }
    .tab-item.active::after {
        content: '';
        position: absolute;
        bottom: -1px;
        left: 0;
        width: 100%;
        height: 2px;
        background-color: #111;
    }

    /* 4. GRID SYSTEM (4 Cột giống hình) */
    .event-grid {
        display: grid;
        grid-template-columns: repeat(4, 1fr); /* 4 cột cứng */
        gap: 24px;
    }

    /* 5. CARD DESIGN (Giống hình) */
    .event-card {
        display: flex;
        flex-direction: column;
        transition: transform 0.2s;
    }
    .event-card:hover { transform: translateY(-3px); }

    /* Phần Ảnh */
    .img-wrapper {
        position: relative;
        border-radius: 12px;
        overflow: hidden;
        aspect-ratio: 16/9; /* Tỉ lệ ảnh chữ nhật */
        margin-bottom: 12px;
    }
    .img-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    /* Badge trạng thái (Đã đóng/Sắp diễn ra) */
    .status-badge {
        position: absolute;
        top: 10px;
        left: 10px;
        background-color: #111827; /* Màu đen */
        color: #fff;
        font-size: 11px;
        font-weight: 700;
        padding: 4px 8px;
        border-radius: 4px;
        text-transform: uppercase;
    }

    /* Phần Nội dung */
    .card-content {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    /* Tag danh mục (Pill shape) */
    .category-tag {
        align-self: flex-start;
        padding: 4px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        background-color: #fce7f3; /* Nền hồng nhạt mặc định */
        color: #be185d; /* Chữ hồng đậm */
    }

    /* Chỉnh màu tag khác nhau cho sinh động giống hình */
    .tag-green { background-color: #dcfce7; color: #15803d; }
    .tag-gray { background-color: #f3f4f6; color: #374151; }

    .card-location {
        font-size: 13px;
        color: #6b7280; /* Màu xám */
    }

    .card-title {
        font-size: 16px;
        font-weight: 700;
        color: #111;
        line-height: 1.4;
        /* Cắt dòng 2 dòng */
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    /* 6. LOAD MORE BUTTON */
    .load-more-container {
        margin-top: 40px;
        text-align: center;
    }
    .btn-load-more {
        width: 100%;
        max-width: 300px;
        padding: 12px 0;
        background-color: #e5e7eb;
        color: #9ca3af;
        font-weight: 600;
        border: none;
        border-radius: 8px;
        cursor: not-allowed; /* Disabled style giống hình */
    }

    /* RESPONSIVE */
    @media (max-width: 1024px) {
        .event-grid { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 768px) {
        .event-grid { grid-template-columns: repeat(2, 1fr); }
    }
    @media (max-width: 480px) {
        .event-grid { grid-template-columns: 1fr; }
    }








    <%--css cua banking--%>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
    body { background-color: #f5f5f5; display: flex; flex-direction: column; min-height: 100vh; }

    /* HEADER (Giữ nguyên class header vì đây là phần chung, nhưng đổi class container bên dưới) */
    .top-header { background: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e0e0e0; height: 70px; }
    .back-btn { color: #333; font-size: 1.1rem; cursor: pointer; }

    .process-steps { display: flex; align-items: center; gap: 15px; }
    .p-step { color: #999; font-weight: 500; font-size: 14px; }
    .p-step.current { color: #0056b3; font-weight: bold; }
    .p-circle { width: 24px; height: 24px; border-radius: 50%; background: #eee; color: #999; display: inline-flex; align-items: center; justify-content: center; margin-right: 5px; }
    .p-step.current .p-circle { background: #0056b3; color: white; }

    /* =========================================
       2. CLASS RIÊNG CHO TRANG QR (KHÔNG TRÙNG TRANG TRƯỚC)
       ========================================= */

    /* Container căn giữa */
    .qr-page-container {
        display: flex;
        justify-content: center;
        padding: 40px 20px;
        width: 100%;
    }

    /* Khung trắng chính */
    .qr-main-panel {
        background: white;
        border-radius: 12px;
        padding: 40px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        width: 100%;
        max-width: 600px;
        text-align: center;
    }

    .qr-page-title {
        font-size: 22px;
        font-weight: bold;
        margin-bottom: 30px;
        color: #333;
        border-bottom: 1px solid #eee;
        padding-bottom: 20px;
    }

    /* Khu vực chứa ảnh QR */
    .qr-img-area { margin-bottom: 25px; }
    .qr-img-border {
        display: inline-block;
        padding: 10px;
        border: 2px solid #e01e7a;
        border-radius: 12px;
        background: #fff;
    }
    .qr-img-border img { width: 100%; max-width: 250px; display: block; }
    .qr-guide-text { font-size: 14px; color: #666; margin-top: 10px; font-style: italic; }

    /* Bảng thông tin (Đổi tên class hoàn toàn) */
    .transfer-details-box {
        background: #f8f9fa;
        border-radius: 8px;
        padding: 20px;
        border: 1px solid #eee;
        text-align: left;
        margin-bottom: 30px;
    }
    .detail-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
        border-bottom: 1px dashed #ddd;
        padding-bottom: 10px;
    }
    .detail-row:last-child { margin-bottom: 0; border-bottom: none; padding-bottom: 0; }

    .detail-label { font-size: 14px; color: #777; font-weight: 500; }
    .detail-value { font-weight: 600; color: #333; font-size: 16px; display: flex; align-items: center; gap: 8px; }

    .btn-copy-text {
        background: none; border: none; color: #0056b3; cursor: pointer; font-size: 14px;
        transition: 0.2s;
    }
    .btn-copy-text:hover { color: #e01e7a; text-decoration: underline; }

    /* Nút bấm phía dưới */
    .qr-actions { display: flex; gap: 15px; justify-content: center; }
    .btn-go-back {
        padding: 14px 25px; border: 1px solid #ddd; background: white; color: #555;
        text-decoration: none; border-radius: 8px; font-weight: 600;
        display: inline-flex; align-items: center;
    }
    .btn-paid-confirm {
        flex: 1; padding: 14px; border: none; background: #e01e7a; color: white;
        border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 16px;
        transition: background 0.3s;
    }
    .btn-paid-confirm:hover { background: #c2185b; }

    /* =========================================
       3. MODAL POPUP (TÊN CLASS MỚI)
       ========================================= */
    .popup-overlay {
        position: fixed; top: 0; left: 0; width: 100%; height: 100%;
        background: rgba(0, 0, 0, 0.6);
        display: none; justify-content: center; align-items: center;
        z-index: 9999; backdrop-filter: blur(5px);
    }
    .popup-content {
        background: white; width: 90%; max-width: 400px; padding: 40px 30px;
        border-radius: 15px; text-align: center;
        box-shadow: 0 20px 50px rgba(0,0,0,0.3);
        animation: popIn 0.3s ease-out;
    }
    @keyframes popIn { from { transform: scale(0.7); opacity: 0; } to { transform: scale(1); opacity: 1; } }

    .tick-icon {
        width: 80px; height: 80px;
        background: #28a745; /* Xanh lá */
        color: white;
        border-radius: 50%;
        display: inline-flex; justify-content: center; align-items: center;
        font-size: 40px; margin-bottom: 25px;
        box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
    }
    .popup-content h3 { color: #333; margin-bottom: 10px; font-size: 24px; }
    .popup-content p { color: #666; font-size: 15px; margin-bottom: 25px; line-height: 1.5; }

    .countdown-badge {
        font-weight: bold; color: #28a745;
        font-size: 16px;
        background: #e6f9ea;
        padding: 8px 20px; border-radius: 20px;
        display: inline-block;
    }











    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background-color: #f5f5f5;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }

    /* =========================================
       2. HEADER & THANH TIẾN TRÌNH (STEPS)
       ========================================= */
    .top-header {
        background: white;
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #e0e0e0;
        height: 70px;
    }

    .back-btn {
        color: #333;
        font-size: 1.1rem;
        cursor: pointer;
    }

    .steps {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .step-item {
        color: #999;
        font-weight: 500;
        font-size: 14px;
    }

    .step-item.active {
        color: #0056b3; /* Màu xanh active */
        font-weight: bold;
    }

    .step-circle {
        width: 24px;
        height: 24px;
        border-radius: 50%;
        background: #eee;
        color: #999;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        margin-right: 5px;
    }

    .step-item.active .step-circle {
        background: #0056b3;
        color: white;
    }

    /* =========================================
       3. BỐ CỤC CHÍNH (LAYOUT 2 CỘT)
       ========================================= */
    .checkout-container {
        display: flex;
        max-width: 1100px;
        margin: 30px auto;
        gap: 30px;
        padding: 0 20px;
        width: 100%;
        align-items: flex-start; /* Giúp 2 cột không bị kéo dãn chiều cao bằng nhau */
    }

    /* =========================================
       4. CỘT TRÁI: TÓM TẮT ĐƠN HÀNG (SUMMARY)
       ========================================= */
    .summary-panel {
        flex: 1; /* Chiếm khoảng 40% */
        background: white;
        border-radius: 8px;
        padding: 20px;
        border: 1px solid #ddd;
    }

    .event-mini-info {
        border-bottom: 1px solid #eee;
        padding-bottom: 15px;
        margin-bottom: 15px;
    }

    .event-mini-info h3 {
        font-size: 16px;
        color: #333;
        margin-bottom: 5px;
    }

    .event-mini-info p {
        font-size: 13px;
        color: #666;
        margin-bottom: 3px;
    }

    .order-items .item {
        display: flex;
        justify-content: space-between;
        margin-bottom: 12px;
        font-size: 14px;
        color: #555;
    }

    .order-items .item span:first-child {
        font-weight: 500;
    }

    .total-section {
        border-top: 1px dashed #ccc;
        padding-top: 15px;
        margin-top: 15px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .total-label {
        font-size: 16px;
        font-weight: bold;
    }

    .total-price {
        font-size: 20px;
        color: #e01e7a; /* Màu hồng chủ đạo */
        font-weight: bold;
    }

    /* =========================================
       5. CỘT PHẢI: FORM NHẬP LIỆU (FORM PANEL)
       ========================================= */
    .form-panel {
        flex: 1.5; /* Chiếm khoảng 60% */
        background: white;
        border-radius: 8px;
        padding: 30px;
        border: 1px solid #ddd;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }

    .panel-title {
        font-size: 18px;
        font-weight: bold;
        margin-bottom: 25px;
        border-left: 4px solid #e01e7a;
        padding-left: 10px;
        color: #333;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        font-size: 14px;
        font-weight: 600;
        margin-bottom: 8px;
        display: block;
        color: #333;
    }

    /* Style chung cho các ô nhập liệu dạng Text */
    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="number"] {
        width: 100%;
        border: 1px solid #ccc;
        padding: 12px 15px;
        border-radius: 6px;
        font-size: 15px;
        transition: border 0.3s;
    }

    input:focus {
        border-color: #e01e7a;
        outline: none;
    }

    /* =========================================
       6. CÁC THÀNH PHẦN ĐẶC BIỆT (MỚI)
       ========================================= */

    /* --- Mã giảm giá --- */
    .discount-container {
        display: flex;
        gap: 10px;
    }

    .discount-container input {
        flex: 1;
    }

    .apply-btn {
        padding: 0 20px;
        border: 1px solid #e01e7a;
        background: white;
        color: #e01e7a;
        border-radius: 6px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    .apply-btn:hover {
        background: #e01e7a;
        color: white;
    }

    /* --- Phương thức thanh toán (Radio Boxes) --- */
    .payment-methods {
        display: flex;
        flex-direction: column;
        gap: 10px;
        margin-top: 10px;
    }

    .method-item {
        display: flex;
        align-items: center;
        padding: 15px;
        border: 1px solid #ccc;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.2s;
        background: #fff;
    }

    .method-item:hover {
        border-color: #e01e7a;
        background: #fff5f8;
    }

    /* Radio button bên trong */
    .method-item input[type="radio"] {
        margin-right: 15px;
        accent-color: #e01e7a;
        transform: scale(1.2);
        width: auto; /* Reset width vì input chung đang để 100% */
    }

    /* Icon box */
    .method-icon-box {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-right: 15px;
        min-width: 40px;
        justify-content: center;
    }

    .method-icon-box i {
        font-size: 24px;
    }

    .method-text {
        font-weight: 500;
        font-size: 15px;
        color: #333;
    }

    .method-subtext {
        font-size: 13px;
        color: #777;
        font-weight: normal;
        margin-left: 5px;
    }

    /* Trạng thái được chọn (Selected) */
    .method-item.selected {
        border: 2px solid #e01e7a;
        background-color: #fff0f5;
    }

    /* --- Checkbox Hoá đơn --- */
    .invoice-section {
        margin-top: 20px;
        padding-top: 20px;
        border-top: 1px solid #eee;
    }

    .checkbox-label {
        display: flex;
        align-items: center;
        cursor: pointer;
        font-weight: 600;
        font-size: 15px;
    }

    .checkbox-label input {
        width: 18px;
        height: 18px;
        margin-right: 10px;
        accent-color: #e01e7a;
    }

    .invoice-fields {
        display: none; /* Mặc định ẩn */
        margin-top: 15px;
        padding: 15px;
        background: #f9f9f9;
        border-radius: 8px;
        border: 1px dashed #ccc;
    }

    /* =========================================
       7. NÚT THANH TOÁN (BUTTON)
       ========================================= */
    .pay-btn {
        width: 100%;
        padding: 16px;
        border-radius: 8px;
        border: none;
        background: #e01e7a;
        color: #fff;
        font-size: 16px;
        font-weight: bold;
        text-transform: uppercase;
        cursor: pointer;
        margin-top: 20px;
        transition: background 0.3s, transform 0.1s;
    }

    .pay-btn:hover {
        background: #c2185b;
    }

    .pay-btn:active {
        transform: scale(0.98);
    }

    /* =========================================
       8. RESPONSIVE (DI ĐỘNG)
       ========================================= */
    @media (max-width: 768px) {
        .checkout-container {
            flex-direction: column-reverse; /* Đảo ngược: Form lên trên, Tóm tắt xuống dưới */
        }

        .summary-panel, .form-panel {
            width: 100%;
        }
    }









<%--css cua ticket--%>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background-color: #f5f5f5;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }

    /* 2. HEADER & CÁC BƯỚC (STEPS) */
    .top-header {
        background: white;
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #e0e0e0;
        height: 70px;
    }

    .back-btn { color: #333; font-size: 1.1rem; cursor: pointer; }

    .steps { display: flex; align-items: center; gap: 15px; }
    .step-item { color: #999; font-weight: 500; font-size: 14px; }
    .step-item.active { color: #0056b3; font-weight: bold; }

    .step-circle {
        width: 24px; height: 24px; border-radius: 50%; background: #eee;
        color: #999; display: inline-flex; align-items: center; justify-content: center;
        margin-right: 5px;
    }
    .step-item.active .step-circle { background: #0056b3; color: white; }

    /* 3. THANH THÔNG TIN (INFO BAR) */
    .info-bar {
        background-color: #222; color: #bbb;
        padding: 10px 30px; font-size: 13px;
        display: flex; align-items: center; gap: 20px;
    }
    .event-name-highlight { color: white; font-weight: bold; font-size: 14px; }
    .info-bar i { margin-right: 4px; }

    /* 4. BỐ CỤC CHÍNH (MAIN LAYOUT) - QUAN TRỌNG */
    .main-container {
        display: flex;
        flex: 1;
        overflow-x: auto;
        /* Dòng này giúp ảnh bên trái KHÔNG bị kéo giãn chiều cao theo bên phải */
        align-items: flex-start;
        padding: 20px; /* Thêm chút khoảng cách cho đẹp */
        gap: 20px;
    }

    .left-panel {
        flex: 1;
        /* background-color: #3a0f0f; */
        border-radius: 10px;
        overflow: hidden;
        /* Giới hạn chiều cao ảnh để không quá to */
        max-height: 600px;
        position: sticky; /* Giúp ảnh trượt theo khi cuộn (tuỳ chọn) */
        top: 20px;
    }

    .left-panel img {
        width: 100%;
        height: 100%;
        object-fit: cover; /* Ảnh sẽ tự cắt cho vừa khung, không bị méo */
        display: block;
    }

    .right-panel {
        width: 450px;
        background: white;
        border: 1px solid #ddd; /* Đổi border-left thành border full cho đẹp */
        border-radius: 8px; /* Bo góc khung phải */
        display: flex;
        flex-direction: column;
    }

    /* 5. DANH SÁCH VÉ (TICKET LIST) */
    .ticket-list-container { flex: 1; overflow-y: auto; padding: 0 20px 20px 20px; }

    .section-title {
        display: flex; justify-content: space-between;
        font-weight: bold; margin: 20px 0 10px 0; font-size: 16px;
    }

    .ticket-item {
        display: flex; justify-content: space-between; align-items: center;
        padding: 15px 0; border-bottom: 1px solid #eee;
    }

    .ticket-info h4 { margin: 0 0 5px 0; font-size: 15px; color: #333; font-weight: 600; }
    .ticket-price { font-weight: normal; font-size: 16px; color: #555; }

    /* 6. NÚT CHỌN SỐ LƯỢNG (QTY) */
    .qty-box {
        display: flex; align-items: center; gap: 10px;
    }
    .qty-btn {
        width: 32px; height: 32px; border-radius: 5px;
        border: none; background: #e01e7a; color: white; font-weight: bold;
        display: flex; align-items: center; justify-content: center; cursor: pointer;
        font-size: 18px; transition: background 0.2s, transform 0.1s;
        user-select: none; /* Chống bôi đen khi click nhanh */
    }
    .qty-btn:hover { background: #c2185b; transform: scale(1.05); }

    input.qty-input {
        width: 45px !important; /* Bắt buộc chiều rộng nhỏ */
        text-align: center;
        font-size: 16px;
        padding: 5px 0 !important; /* Padding nhỏ lại */
        border: 1px solid #e01e7a;
        border-radius: 5px;
        background: #fff;
        margin: 0; /* Xoá margin thừa */
    }

    /* 7. PHẦN TÓM TẮT ĐƠN HÀNG (SUMMARY - CẦN THIẾT CHO JS) */
    .summary-section {
        background-color: #f8f9fa;
        padding: 12px;
        border-radius: 8px;
        margin-bottom: 15px;
        font-size: 14px;
        display: none; /* Mặc định ẩn, JS sẽ hiện lên */
        border: 1px dashed #ccc;
    }
    .summary-item {
        display: flex; justify-content: space-between;
        margin-bottom: 5px; color: #555;
    }
    .summary-total {
        border-top: 1px solid #ddd;
        margin-top: 8px;
        padding-top: 8px;
        display: flex; justify-content: space-between;
        font-weight: bold; font-size: 16px; color: #e01e7a; /* Màu hồng theo theme */
    }

    /* 8. FOOTER & BUTTON */
    .booking-footer {
        background: white; border-top: 1px solid #ddd;
        padding: 15px 20px;
        box-shadow: 0 -2px 10px rgba(0,0,0,0.05);
        border-radius: 0 0 8px 8px;
    }
    .footer-header {
        display: flex; justify-content: space-between; align-items: center;
        margin-bottom: 15px; cursor: pointer; font-weight: bold;
        padding-bottom: 5px;
    }

    .continue-btn {
        width: 100%; padding: 14px; border-radius: 8px; border: none;
        background: #ccc; color: #fff; font-size: 18px; font-weight: bold;
        cursor: not-allowed; transition: background 0.3s;
    }

    /* Khi nút active thì chuyển sang màu hồng chủ đạo */
    .continue-btn.active {
        background: #e01e7a;
        cursor: pointer;
    }
    .continue-btn.active:hover {
        background: #c2185b;
    }







	<%-- css cua event-detail.jsp--%>
	html {
		height: 100%;
	}

	body {
		font-family: Arial, sans-serif;
		margin: 0;
		padding: 0; /* <-- ĐÃ SỬA TỪ 40px THÀNH 0 */
		color: #ffffff; /* Chữ trắng */

		/* Lớp phủ màu đỏ đô bán trong suốt */
		background-color: rgba(58, 15, 15, 0.85);

		position: relative;
		min-height: 100vh;
		box-sizing: border-box;
	}

	/* Ảnh nền mờ */
	body::before {
		content: '';
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		z-index: -1;

		/* --- THAY ẢNH NỀN CỦA BẠN VÀO ĐÂY --- */
		/* Ảnh này chỉ là ví dụ, bạn hãy thay bằng URL ảnh của mình */
		background: url('${eventDetail.imageUrl}') no-repeat center center;
		background-size: cover;

		-webkit-filter: blur(10px);
		filter: blur(10px);
		transform: scale(1.1);
	}

	.detail-container {
		display: flex;
		gap: 40px;
		max-width: 1100px;
		margin: auto;

		/* Thêm padding 40px vào đây để bù lại phần đã xóa ở body */
		padding: 40px;
	}

	.poster-column {
		width: 40%;
	}

	.event-poster {
		width: 100%;
		border-radius: 10px;
		box-shadow: 0 4px 12px rgba(0,0,0,0.2);
	}

	.buy-button {
		width: 100%;
		padding: 15px;
		margin-top: 20px;
		font-size: 18px;
		/* Màu hồng magenta như trong hình */
		background: #e01e7a;
		color: white;
		border: none;
		border-radius: 8px;
		cursor: pointer;
		text-transform: uppercase;
		font-weight: bold;
	}

	.info-column {
		width: 60%;
	}

	.status-tag {
		display: inline-block;
		padding: 6px 12px;
		/* Màu xanh lá nhạt như trong hình */
		background: #6aaa64;
		color: white;
		border-radius: 6px;
		margin-bottom: 15px;
		font-size: 14px;
		font-weight: bold;
	}

	.event-title {
		margin: 10px 0 25px 0;
		font-size: 32px;
		text-transform: uppercase;
		font-weight: bold;
		color: #ffffff;
	}

	.info-block {
		list-style: none;
		padding: 0;
		margin: 0;
	}

	.info-item {
		display: flex;
		gap: 20px;
		margin-bottom: 25px;
		font-size: 16px;
		align-items: flex-start;
	}

	.info-item i {
		font-size: 20px;
		color: #e0e0e0;
		margin-top: 5px;
		width: 20px;
		text-align: center;
	}

	.info-text strong {
		display: block;
		font-size: 17px;
		color: #ffffff;
		margin-bottom: 4px;
	}

	.info-text span {
		color: #e0e0e0; /* Màu chữ phụ xám nhạt */
	}

	/* --- CSS CHO MÔ TẢ (Giữ nguyên) --- */
	.description-block {
		margin-top: 30px;
		margin-bottom: 25px;
		border-top: 1px solid #7a7a7a; /* Đường kẻ phân cách */
		padding-top: 25px;
	}

	.description-block h3 {
		font-size: 18px;
		font-weight: bold;
		text-transform: uppercase;
		color: #ffffff;
		margin: 0 0 10px 0;
	}

	.description-block p {
		font-size: 16px;
		color: #e0e0e0;
		line-height: 1.6; /* Giãn dòng cho dễ đọc */
		margin: 0;
		/* Cho phép xuống dòng tự động từ \n trong database */
		white-space: pre-wrap;
	}
	/* --- KẾT THÚC CSS MÔ TẢ --- */


	.share-buttons {
		margin-top: 20px;
		display: flex;
		gap: 10px;
		/* --- THAY ĐỔI: Căn lề = 20px (width icon) + 20px (gap) --- */
		margin-left: 40px;
	}

	.share-btn {
		background: #4a4a4a;
		color: #fff;
		border-radius: 50%;
		/* --- THAY ĐỔI: Thu nhỏ nút --- */
		width: 32px;
		height: 32px;
		display: inline-flex;
		align-items: center;
		justify-content: center;
		font-size: 15px; /* <-- Thu nhỏ icon */
		text-decoration: none;
	}

	/* === CSS CHUNG === */
	body {
		font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
		margin: 0;
		background-color: #f9f9f9;
	}

	/* === CSS CHO PHẦN THÂN TRANG (BODY) === */
	.page-content {
		max-width: 1200px;
		margin: 0 auto;
		padding: 24px;
	}

	/* --- Banner chính --- */
	.hero-banner {
		width: 100%;
		margin-bottom: 32px;
	}
	.hero-banner img {
		width: 100%;
		height: auto;
		border-radius: 16px;
	}

	/* --- Khu vực sự kiện --- */
	.event-section h2 {
		font-size: 24px;
		color: #111;
		margin-bottom: 16px;
	}
	.user-navigation .nav-link {
		text-decoration: none;
		color: #333;
		font-size: 15px;
		font-weight: 600;
		padding: 8px 16px;      /* Thêm padding để hover đẹp hơn */
		border-radius: 8px;     /* Bo tròn góc */
		background-color: #ffffff; /* Nền mặc định */
		transition: background-color 0.2s, color 0.2s;
	}

	.user-navigation .nav-link:hover {
		background-color: #e0e0e0; /* Màu xám nhạt khi hover */
		color: #000;               /* Có thể đổi màu chữ khi hover */
	}


	/* --- Các tab điều hướng --- */
	.event-tabs ul {
		display: flex;
		align-items: center;
		list-style: none;
		padding: 0;
		margin: 0 0 24px 0;
		overflow-x: auto;
		white-space: nowrap;
	}
	.event-tabs li {
		margin-right: 28px;
	}
	.event-tabs li a {
		text-decoration: none;
		color: #555;
		font-size: 16px;
		font-weight: 600;
		padding-bottom: 8px;
		border-bottom: 3px solid transparent;
	}
	.event-tabs li a:hover {
		color: #0d00a4;
	}
	.event-tabs li a.active {
		color: #0d00a4;
		border-bottom-color: #0d00a4;
	}
	.event-tabs li a.tab-more {
		font-size: 20px;
		color: #888;
	}

	/* --- Lưới sản phẩm --- */
	.product-grid {
		display: grid;
		grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
		gap: 24px;
	}
    .card-link {
        text-decoration: none; /* Xoá gạch chân */
        color: inherit; /* Giữ màu chữ gốc, không bị biến thành màu xanh link */
        display: block; /* Giúp thẻ a bao trùm đúng khối div */
        transition: transform 0.3s;
    }
    .card-link:hover {
        transform: translateY(-5px); /* Hiệu ứng nổi lên khi di chuột */
    }

	/* --- Thẻ sản phẩm (Card) --- */
	.product-card {
		background-color: #ffffff;
		border-radius: 12px;
		overflow-y: auto;

		box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
		transition: transform 0.2s ease-in-out;
	}
	.product-card:hover {
		transform: translateY(-5px);
	}

	.card-image {
		position: relative;
	}
	.card-image img {
		width: 100%;
		height: 170px;
		object-fit: cover;
		display: block;
	}

	/* --- Tag trên ảnh (Hết hàng, Đã đóng) --- */
	.card-badge {
		position: absolute;
		top: 12px;
		left: 12px;
		padding: 4px 10px;
		border-radius: 6px;
		color: #ffffff;
		font-size: 12px;
		font-weight: bold;
	}
	.badge-black {
		background-color: rgba(0, 0, 0, 0.7);
	}
	.badge-red {
		background-color: #d90000;
	}

	/* --- Nội dung thẻ --- */
	.card-content {
		padding: 16px;
	}
	.card-category {
		display: block;
		font-size: 13px;
		color: #e000b8;
		font-weight: 600;
		margin-bottom: 4px;
	}
	.card-location {
		display: block;
		font-size: 13px;
		color: #777;
		margin-bottom: 10px;
	}
	.card-title {
		font-size: 16px;
		color: #111;
		margin: 0;
		display: -webkit-box;
		-webkit-line-clamp: 2;
		-webkit-box-orient: vertical;
		overflow-y: auto;

		text-overflow: ellipsis;
		min-height: 48px;
	}

	/* Thiết lập chung */
	body {
		font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
		margin: 0;
		/* Lưu ý: Bạn nên chuyển 'background-color' ra file CSS chung của
           trang index.jsp, vì header không nên quyết định màu nền của cả trang.
           Nhưng để cho đơn giản, tôi tạm để ở đây.
         */
		background-color: #f9f9f9;
	}

	/* Container Header chính */
	.main-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		padding: 16px 32px;
		background-color: #ffffff;
		border-bottom: 1px solid #e0e0e0;
	}

	/* 1. Logo */
	.header-logo a {
		text-decoration: none;
		font-weight: bold;
		font-size: 32px;
		letter-spacing: -1px;
	}
	.logo-text-T {
		color: #e000b8; /* Màu hồng/tím của logo */
	}
	.logo-text-rest {
		color: #0d00a4; /* Màu xanh đậm của logo */
	}

	/* 2. Thanh tìm kiếm */
	.search-container {
		display: flex;
		align-items: center;
		flex-grow: 1; /* Cho phép thanh tìm kiếm co giãn */
		max-width: 600px; /* Giới hạn chiều rộng tối đa */
		margin: 0 24px;
		background-color: #f5f5f5; /* Màu nền xám rất nhạt */
		border: 1px solid #e0e0e0;
		border-radius: 50px; /* Bo tròn hoàn toàn */
		padding: 4px 8px;
	}

	.location-picker {
		display: flex;
		align-items: center;
		padding: 8px 16px;
		cursor: pointer;
		font-size: 14px;
		font-weight: 500;
		color: #333;
	}

	.icon-arrow {
		font-size: 10px;
		margin-left: 8px;
		color: #555;
	}

	.search-divider {
		width: 1px;
		height: 24px;
		background-color: #dcdcdc;
	}

	.search-input {
		flex-grow: 1; /* Lấp đầy không gian còn lại */
		border: none;
		outline: none;
		background: transparent;
		padding: 8px 16px;
		font-size: 14px;
	}
	.search-input::placeholder {
		color: #999;
	}

	.search-button {
		border: none;
		background: transparent;
		cursor: pointer;
		padding: 8px;
		display: flex;
		align-items: center;
		justify-content: center;
	}
	.icon-search {
		font-size: 18px;
		color: #333;
	}

	/* 3. Hành động người dùng */
	.user-navigation {
		display: flex;
		align-items: center;
		gap: 24px; /* Khoảng cách giữa các mục */
	}

	.nav-link {
		text-decoration: none;
		color: #333;
		font-size: 15px;
		font-weight: 600;
	}
	.nav-link:hover {
		color: #e000b8;
	}

	.language-selector {
		display: flex;
		align-items: center;
		gap: 6px;
		cursor: pointer;
		font-size: 15px;
		font-weight: 600;
	}
	.icon-flag {
		font-size: 18px;
	}
</style>
<%-- ========= KẾT THÚC PHẦN CSS ========== --%>


<%-- ========= PHẦN HTML CỦA HEADER ========== --%>
<header class="main-header">
	<div class="header-logo">
		<a href="/">
			<span class="logo-text-T">T</span><span class="logo-text-rest">icket</span>
		</a>
	</div>

    <form action="<c:url value='/trang-chu/tim-kiem'/>" method="get" class="search-container">

        <div class="location-picker">
            <span>Tất cả địa điểm</span>
            <span class="icon-arrow">▼</span>
        </div>

        <div class="search-divider"></div>

        <input type="text"
               name="keyword"
               class="search-input"
               placeholder="Tìm kiếm sự kiện, nghệ sĩ,..."
               value="${currentKeyword}">

        <button type="submit" class="search-button">
            <span class="icon-search">🔍</span> </button>

    </form>


    <nav class="user-navigation">

    <!-- Nếu CHƯA đăng nhập -->
    <c:if test="${pageContext.request.userPrincipal == null}">
        <a href="<c:url value='/login'/>" class="nav-link">
            <button class ="nav-link">
                Đăng nhập
            </button>
        </a>

        <a href="<c:url value='/register'/>" class="nav-link">
            <button class ="nav-link">
                Đăng ký
            </button>
        </a>
    </c:if>

    <!-- Nếu ĐÃ đăng nhập -->
    <c:if test="${pageContext.request.userPrincipal != null}">
        <span class="nav-link">
            Xin chào, ${pageContext.request.userPrincipal.name}
        </span>
        <!-- Lịch sử đặt vé -->
    <a href="<c:url value='/order-history'/>" class="nav-link">
        <button class="nav-link">Lịch sử đặt vé</button>
    </a>

        <a href="<c:url value='/logout'/>" class="nav-link">
            <button class ="nav-link">
                Đăng xuất
            </button>
        </a>
    </c:if>

</nav>

</header>