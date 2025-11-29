<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%-- ========= MODERN FOOTER ========== --%>
<footer class="ticket-footer">
    <div class="footer-content">
        <div class="container">
            <div class="footer-row">

                <div class="footer-col brand-col">
                    <a href="/" class="footer-logo">
                        <i class="fas fa-ticket-alt"></i> Ticket<span class="highlight">Booking</span>
                    </a>
                    <p class="brand-desc">
                        Nền tảng đặt vé sự kiện trực tuyến hàng đầu Việt Nam. Trải nghiệm mua vé nhanh chóng, an toàn và tiện lợi.
                    </p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                        <a href="#"><i class="fab fa-tiktok"></i></a>
                    </div>
                </div>

                <div class="footer-col">
                    <h4>Khám phá</h4>
                    <ul>
                        <li><a href="#">Sự kiện nổi bật</a></li>
                        <li><a href="#">Nhạc sống & Concert</a></li>
                        <li><a href="#">Hội thảo & Workshop</a></li>
                        <li><a href="#">Thể thao</a></li>
                    </ul>
                </div>

                <div class="footer-col">
                    <h4>Hỗ trợ khách hàng</h4>
                    <ul>
                        <li><a href="#">Trung tâm trợ giúp</a></li>
                        <li><a href="#">Chính sách bảo mật</a></li>
                        <li><a href="#">Điều khoản sử dụng</a></li>
                        <li><a href="#">Liên hệ hợp tác</a></li>
                    </ul>
                </div>

                <div class="footer-col newsletter-col">
                    <h4>Nhận ưu đãi</h4>
                    <p>Đăng ký để nhận thông tin vé sớm nhất và mã giảm giá độc quyền.</p>
                    <form class="newsletter-form">
                        <input type="email" placeholder="Email của bạn...">
                        <button type="button"><i class="fas fa-paper-plane"></i></button>
                    </form>

                    <div class="contact-info mt-3">
                        <p><i class="fas fa-phone-alt"></i> 1900 123 456</p>
                        <p><i class="fas fa-envelope"></i> hotro@ticket.vn</p>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="container bottom-flex">
            <p class="copyright">&copy; 2025 Ticket System. All Rights Reserved.</p>
            <div class="payment-icons">
                <i class="fab fa-cc-visa"></i>
                <i class="fab fa-cc-mastercard"></i>
                <i class="fab fa-cc-paypal"></i>
                <i class="fab fa-apple-pay"></i>
            </div>
        </div>
    </div>
</footer>

<style>
    /* RESET CƠ BẢN TRONG FOOTER ĐỂ KHÔNG BỊ ẢNH HƯỞNG BỞI CSS NGOÀI */
    .ticket-footer {
        background-color: #1a1a2e; /* Nền xanh đen tối */
        color: #bdc1c6;
        font-family: 'Segoe UI', sans-serif;
        font-size: 14px;
        margin-top: auto; /* Đẩy footer xuống đáy nếu nội dung ngắn */
        border-top: 4px solid #e01e7a; /* Đường viền hồng tạo điểm nhấn */
    }

    .ticket-footer .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }

    /* PHẦN NỘI DUNG CHÍNH */
    .footer-content {
        padding: 60px 0;
    }

    .footer-row {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        gap: 30px;
    }

    .footer-col {
        flex: 1;
        min-width: 200px;
    }

    /* CỘT BRAND */
    .brand-col {
        flex: 1.5; /* Cột này rộng hơn chút */
    }

    .footer-logo {
        font-size: 26px;
        font-weight: 800;
        color: #fff;
        text-decoration: none;
        display: inline-block;
        margin-bottom: 20px;
    }
    .footer-logo i { color: #e01e7a; margin-right: 5px; }
    .footer-logo .highlight { color: #e01e7a; }

    .brand-desc {
        line-height: 1.6;
        margin-bottom: 20px;
        color: #a0a3b1;
    }

    /* SOCIAL ICONS */
    .social-links {
        display: flex;
        gap: 15px;
    }
    .social-links a {
        width: 36px;
        height: 36px;
        background: rgba(255,255,255,0.1);
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        color: #fff;
        text-decoration: none;
        transition: 0.3s;
    }
    .social-links a:hover {
        background: #e01e7a;
        transform: translateY(-3px);
    }

    /* TIÊU ĐỀ CỘT */
    .footer-col h4 {
        color: #fff;
        font-size: 18px;
        margin-bottom: 25px;
        font-weight: 600;
        position: relative;
    }
    /* Gạch chân nhỏ dưới tiêu đề */
    .footer-col h4::after {
        content: '';
        position: absolute;
        left: 0;
        bottom: -8px;
        width: 30px;
        height: 2px;
        background: #e01e7a;
    }

    /* DANH SÁCH LINK */
    .footer-col ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }
    .footer-col ul li {
        margin-bottom: 12px;
    }
    .footer-col ul li a {
        color: #bdc1c6;
        text-decoration: none;
        transition: 0.3s;
        display: inline-block;
    }
    .footer-col ul li a:hover {
        color: #e01e7a;
        transform: translateX(5px); /* Hiệu ứng trượt sang phải */
    }

    /* FORM NEWSLETTER */
    .newsletter-form {
        display: flex;
        margin-top: 15px;
        position: relative;
    }
    .newsletter-form input {
        width: 100%;
        padding: 12px 15px;
        border-radius: 5px;
        border: none;
        background: rgba(255,255,255,0.1);
        color: #fff;
        outline: none;
    }
    .newsletter-form button {
        position: absolute;
        right: 0;
        top: 0;
        height: 100%;
        width: 40px;
        border: none;
        background: #e01e7a;
        color: #fff;
        border-radius: 0 5px 5px 0;
        cursor: pointer;
        transition: 0.3s;
    }
    .newsletter-form button:hover {
        background: #c2185b;
    }

    .contact-info p {
        margin: 8px 0;
        font-size: 14px;
        color: #a0a3b1;
    }
    .contact-info i {
        color: #e01e7a;
        margin-right: 8px;
        width: 16px;
    }

    /* FOOTER BOTTOM */
    .footer-bottom {
        background: #131322; /* Màu đậm hơn nền chính */
        padding: 20px 0;
        border-top: 1px solid rgba(255,255,255,0.05);
    }
    .bottom-flex {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
    }
    .payment-icons {
        display: flex;
        gap: 15px;
        font-size: 24px;
        color: #666;
    }
    .payment-icons i:hover {
        color: #fff;
    }

    /* RESPONSIVE */
    @media (max-width: 768px) {
        .footer-row {
            flex-direction: column;
            gap: 40px;
        }
        .bottom-flex {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
    }
</style>