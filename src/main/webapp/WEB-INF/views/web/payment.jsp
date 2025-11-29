<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Thanh toán - ${event.name}</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>

  </style>
</head>

<body>

<header class="top-header">
  <div class="header-left">
    <a href="javascript:history.back()" class="back-btn"><i class="fas fa-chevron-left"></i></a>
    <div class="steps">
      <div class="step-item"><span class="step-circle">1</span> Chọn vé</div>
      <div class="step-item"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc;"></i></div>
      <div class="step-item active"><span class="step-circle">2</span> Thanh toán</div>
      <div class="step-item"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc;"></i></div>
      <div class="step-item"><span class="step-circle">3</span> Hoàn tất</div>
    </div>
  </div>
</header>

<div class="checkout-container">

  <div class="summary-panel">
    <div class="event-mini-info">
      <h3>${event.name}</h3>
      <p><i class="far fa-calendar-alt"></i> ${event.date}</p>
      <p><i class="fas fa-map-marker-alt"></i> ${event.location}</p>
    </div>

    <div class="order-items">
      <h4 style="margin-bottom: 15px; font-size: 14px; color:#888;">CHI TIẾT VÉ</h4>
      <c:forEach var="item" items="${cartList}">
        <div class="item">
          <span>${item.name} <small>(x${item.quantity})</small></span>
          <span><fmt:formatNumber value="${item.total}" type="number"/> đ</span>
        </div>
      </c:forEach>
    </div>

    <div class="total-section">
      <span class="total-label">Tổng thanh toán</span>
      <span class="total-price">
            <fmt:formatNumber value="${grandTotal}" type="number"/> VNĐ
        </span>
    </div>
  </div>

  <div class="form-panel">
    <div class="panel-title">Thông tin thanh toán</div>

    <form action="<c:url value='/chuyen_khoan'/>" method="post">
      <input type="hidden" name="ticketData" value='${ticketData}'>
      <input type="hidden" name="totalAmount" value='${grandTotal}'>

      <div class="form-group">
        <label>Họ và tên</label>
        <input type="text" name="fullName" required placeholder="Ví dụ: Nguyễn Văn A">
      </div>

      <div class="form-group">
        <label>Email nhận vé</label>
        <input type="email" name="email" required placeholder="name@example.com">
      </div>

      <div class="form-group">
        <label>Số điện thoại</label>
        <input type="tel" name="phone" required placeholder="09xxxxxxxxx">
      </div>

      <div class="form-group">
        <label>Mã giảm giá</label>
        <div class="discount-container">
          <input type="text" name="discountCode" placeholder="Nhập mã khuyến mãi...">
          <button type="button" class="apply-btn">Áp dụng</button>
        </div>
      </div>

      <div class="form-group">
        <label>Phương thức thanh toán</label>
        <div class="payment-methods">

          <label class="method-item selected" onclick="selectMethod(this)">
            <input type="radio" name="paymentMethod" value="BANK_TRANSFER" checked>

            <div class="method-icon-box">
              <i class="fas fa-qrcode" style="color: #0056b3;"></i>
            </div>

            <div class="method-text">
              Chuyển khoản ngân hàng
              <span class="method-subtext">(Quét mã QR)</span>
            </div>
          </label>

          <label class="method-item" onclick="selectMethod(this)">
            <input type="radio" name="paymentMethod" value="INT_CARD">

            <div class="method-icon-box">
              <i class="fab fa-cc-visa" style="color: #1a1f71;"></i>
              <i class="fab fa-cc-mastercard" style="color: #eb001b; margin-left: 5px;"></i>
            </div>

            <div class="method-text">
              Thẻ Quốc tế
              <span class="method-subtext">(Visa, MasterCard, JCB)</span>
            </div>
          </label>

        </div>
      </div>

      <div class="invoice-section">
        <label class="checkbox-label">
          <input type="checkbox" name="requireInvoice" id="invoiceCheck" onchange="toggleInvoice()">
          Yêu cầu xuất hoá đơn công ty (VAT)
        </label>

        <div class="invoice-fields" id="invoiceArea">
          <div class="form-group">
            <label>Tên công ty</label>
            <input type="text" name="companyName" placeholder="Nhập tên công ty đầy đủ">
          </div>
          <div class="form-group">
            <label>Mã số thuế</label>
            <input type="text" name="taxId" placeholder="Mã số thuế">
          </div>
          <div class="form-group">
            <label>Địa chỉ công ty</label>
            <input type="text" name="companyAddress" placeholder="Địa chỉ đăng ký kinh doanh">
          </div>
        </div>
      </div>
        <button type="submit" class="pay-btn">
          Thanh toán ngay <i class="fas fa-arrow-right" style="margin-left:8px;"></i>
        </button>

      </form>






    </form>
  </div>

</div>

<script>
  function toggleInvoice() {
    var checkBox = document.getElementById("invoiceCheck");
    var area = document.getElementById("invoiceArea");
    area.style.display = checkBox.checked ? "block" : "none";
  }

  function selectMethod(element) {
    var items = document.querySelectorAll('.method-item');
    items.forEach(function(item) { item.classList.remove('selected'); });
    element.classList.add('selected');
    element.querySelector('input[type="radio"]').checked = true;
  }
</script>

</body>
</html>