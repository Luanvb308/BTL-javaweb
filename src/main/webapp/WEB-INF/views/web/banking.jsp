<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán chuyển khoản</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* =========================================
           1. RESET & FONT
           ========================================= */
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
    </style>
</head>

<body>

<header class="top-header">
    <div class="header-left">
        <a href="javascript:history.back()" class="back-btn"><i class="fas fa-chevron-left"></i></a>
        <div class="process-steps">
            <div class="p-step"><span class="p-circle">1</span> Chọn vé</div>
            <div class="p-step"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc;"></i></div>
            <div class="p-step"><span class="p-circle">2</span> Thanh toán</div>
            <div class="p-step"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc;"></i></div>
            <div class="p-step current"><span class="p-circle">3</span> Hoàn tất</div>
        </div>
    </div>
</header>

<div class="qr-page-container">

    <div class="qr-main-panel">
        <div class="qr-page-title">Quét mã để thanh toán</div>

        <div class="qr-img-area">
            <div class="qr-img-border">
                <img src="https://img.vietqr.io/image/MB-9999999999-compact2.png?amount=${grandTotal}&addInfo=TICKET ${orderId}&accountName=CONG TY TICKET SYSTEM" alt="QR Code">
            </div>
            <div class="qr-guide-text">
                <i class="fas fa-camera"></i> Sử dụng App Ngân hàng hoặc Ví điện tử
            </div>
        </div>

        <div class="transfer-details-box">
            <div class="detail-row">
                <div class="detail-label">Ngân hàng</div>
                <div class="detail-value">MB BANK (Quân Đội)</div>
            </div>

            <div class="detail-row">
                <div class="detail-label">Số tài khoản</div>
                <div class="detail-value">
                    <span id="accNum">9999 999 999</span>
                    <button class="btn-copy-text" onclick="copyText('accNum')"><i class="far fa-copy"></i> Copy</button>
                </div>
            </div>

            <div class="detail-row">
                <div class="detail-label">Số tiền</div>
                <div class="detail-value" style="color: #e01e7a;">
                    <fmt:formatNumber value="${grandTotal}" type="number"/> VNĐ
                    <button class="btn-copy-text" onclick="copyTextVal('${grandTotal}')"><i class="far fa-copy"></i></button>
                </div>
            </div>

            <div class="detail-row" style="border-bottom:none;">
                <div class="detail-label">Nội dung</div>
                <div class="detail-value">
                    <span id="contentTx" style="background:#fff0f5; padding: 4px 8px; border-radius: 4px; color: #e01e7a;">TICKET ${orderId}</span>
                    <button class="btn-copy-text" onclick="copyText('contentTx')"><i class="far fa-copy"></i> Copy</button>
                </div>
            </div>
        </div>

        <div class="qr-actions">
            <a href="javascript:history.back()" class="btn-go-back">
                <i class="fas fa-arrow-left" style="margin-right:5px;"></i> Quay lại
            </a>
            <button class="btn-paid-confirm" onclick="confirmPayment()">
                <i class="fas fa-check-circle" style="margin-right:5px;"></i> Tôi đã chuyển khoản
            </button>
        </div>

    </div>

</div>

<div class="popup-overlay" id="successPopup">
    <div class="popup-content">
        <div class="tick-icon">
            <i class="fas fa-check"></i>
        </div>

        <h3>Thanh toán thành công!</h3>
        <p>Cảm ơn bạn đã mua vé.<br>Hệ thống đang chuyển hướng về trang chủ.</p>

        <div class="countdown-badge">
            Về trang chủ sau <span id="timerCount">3</span>s
        </div>
    </div>
</div>

<script>
    // Hàm Copy
    function copyText(id) {
        navigator.clipboard.writeText(document.getElementById(id).innerText);
        alert("Đã sao chép!");
    }
    function copyTextVal(val) {
        navigator.clipboard.writeText(val);
        alert("Đã sao chép số tiền!");
    }

    // Hàm xử lý khi bấm nút xác nhận
    function confirmPayment() {
        // 1. Hiện Modal (đã đổi ID)
        document.getElementById('successPopup').style.display = 'flex';

        // 2. Đếm ngược 3s
        let timeLeft = 3;
        const timerDisplay = document.getElementById('timerCount');

        // Link về trang chủ
        const homeUrl = "<c:url value='/trang-chu/0'/>";

        const interval = setInterval(() => {
            timeLeft--;
            timerDisplay.innerText = timeLeft;

            if (timeLeft <= 0) {
                clearInterval(interval);
                window.location.href = homeUrl;
            }
        }, 1000);
    }
</script>

</body>
</html>