<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Ticket System</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        /* 1. CẤU HÌNH CHUNG */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            /* Nền Gradient Tím - Hồng (Style sự kiện/nhạc hội) */
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #e01e7a 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* 2. KHUNG ĐĂNG NHẬP (CARD) */
        .login-wrapper {
            width: 100%;
            max-width: 450px;
            padding: 20px;
        }

        .card {
            background-color: #ffffff;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            padding: 40px;
            text-align: center;
            position: relative;
        }

        /* Logo/Icon vé */
        .brand-icon {
            width: 70px;
            height: 70px;
            background: #fff0f5;
            color: #e01e7a;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(224, 30, 122, 0.2);
        }

        h2 {
            color: #333;
            font-weight: 700;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        p.subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* 3. FORM INPUT */
        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }

        .input-group {
            position: relative;
        }

        .input-group i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px 12px 45px; /* Padding trái chừa chỗ cho icon */
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
            background: #f9f9f9;
        }

        .form-control:focus {
            background: #fff;
            border-color: #e01e7a;
            box-shadow: 0 0 0 3px rgba(224, 30, 122, 0.1);
            outline: none;
        }

        /* 4. CHECKBOX & FORGOT PASSWORD */
        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 13px;
        }

        .form-check {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
            cursor: pointer;
        }

        .form-check input {
            accent-color: #e01e7a;
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .forgot-pass {
            color: #e01e7a;
            text-decoration: none;
            font-weight: 600;
        }
        .forgot-pass:hover { text-decoration: underline; }

        /* 5. NÚT ĐĂNG NHẬP */
        .btn-login {
            background-color: #e01e7a;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            width: 100%;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            text-transform: uppercase;
        }

        .btn-login:hover {
            background-color: #c2185b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(224, 30, 122, 0.4);
        }

        /* 6. MẠNG XÃ HỘI */
        .social-login {
            margin-top: 30px;
            border-top: 1px solid #eee;
            padding-top: 20px;
        }

        .social-icons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 15px;
        }

        .social-btn {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            text-decoration: none;
            transition: 0.3s;
        }
        .social-btn:hover { transform: scale(1.1); }
        .fb { background: #3b5998; }
        .tw { background: #1da1f2; }
        .gg { background: #db4437; }

        /* 7. ALERT BOX (THÔNG BÁO LỖI) */
        .alert {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .alert-danger {
            background-color: #ffe6e6;
            color: #d63031;
            border: 1px solid #ffcccc;
        }
        .alert-warning {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeeba;
        }

        /* FOOTER LINK */
        .signup-link {
            margin-top: 20px;
            font-size: 14px;
            color: #666;
        }
        .signup-link a {
            color: #e01e7a;
            font-weight: bold;
            text-decoration: none;
        }
    </style>
</head>
<body>

    <div class="login-wrapper">
        <div class="card">

            <div class="brand-icon">
                <i class="fas fa-ticket-alt"></i>
            </div>

            <h2>Đăng nhập</h2>
            <p class="subtitle">Chào mừng bạn quay trở lại Ticket System</p>

            <c:if test="${param.incorrectAccount != null}">
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i> Tên đăng nhập hoặc mật khẩu sai!
                </div>
            </c:if>
            <c:if test="${param.accessDenied != null}">
                <div class="alert alert-danger">
                    <i class="fas fa-ban"></i> Bạn không có quyền truy cập!
                </div>
            </c:if>
            <c:if test="${param.sessionTimeout != null}">
                <div class="alert alert-warning">
                    <i class="fas fa-clock"></i> Phiên đăng nhập đã hết hạn.
                </div>
            </c:if>

            <form action="j_spring_security_check" id="formLogin" method="post">

                <div class="form-group">
                    <label class="form-label" for="userName">Tài khoản</label>
                    <div class="input-group">
                        <i class="fas fa-user"></i>
                        <input type="text" class="form-control" id="userName" name="j_username" placeholder="Nhập email hoặc username" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="password">Mật khẩu</label>
                    <div class="input-group">
                        <i class="fas fa-lock"></i>
                        <input type="password" class="form-control" id="password" name="j_password" placeholder="Nhập mật khẩu" required>
                    </div>
                </div>

                <div class="form-options">
                    <label class="form-check">
                        <input type="checkbox" id="rememberMe">
                        Ghi nhớ đăng nhập
                    </label>
                    <a href="#!" class="forgot-pass">Quên mật khẩu?</a>
                </div>

                <button type="submit" class="btn-login">ĐĂNG NHẬP</button>
            </form>

            <div class="signup-link">
                Chưa có tài khoản? <a href="<c:url value='/dang-ky'/>">Đăng ký ngay</a>
            </div>

        </div>
    </div>

</body>
</html>