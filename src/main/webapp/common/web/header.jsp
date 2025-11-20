<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Hoặc: <%@ taglib prefix="c" uri="jakarta.tags.core" %> (cho Spring Boot 3+) --%>

<%-- ========= PHẦN CSS ĐƯỢC THÊM VÀO ========== --%>
<style>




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

	/* --- Thẻ sản phẩm (Card) --- */
	.product-card {
		background-color: #ffffff;
		border-radius: 12px;
		overflow: hidden;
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
		overflow: hidden;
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

	<div class="search-container">
		<div class="location-picker">
			<span>Tất cả địa điểm</span>
			<span class="icon-arrow">▼</span>
		</div>
		<div class="search-divider"></div>
		<input type="text" class="search-input" placeholder="Tìm kiếm sự kiện, nghệ sĩ,...">
		<button class="search-button">
			<span class="icon-search">🔍</span>
		</button>
	</div>

	<nav class="user-navigation">
		<a href="/login" class="nav-link">Đăng nhập</a>
		<a href="/register" class="nav-link">Đăng ký</a>

	</nav>
</header>