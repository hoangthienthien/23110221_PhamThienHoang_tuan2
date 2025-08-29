<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .register-box {
            width: 450px; margin: 50px auto; padding: 20px;
            background: white; border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 { text-align: center; margin-bottom: 20px; }
        .input-group { margin-bottom: 15px; display: flex; align-items: center; }
        .input-group i { margin-right: 10px; color: #555; }
        input[type="text"], input[type="password"], input[type="email"] {
            width: 100%; padding: 10px;
            border: 1px solid #ccc; border-radius: 5px;
        }
        button {
            width: 100%; padding: 10px;
            background: #28a745; color: white; border: none; border-radius: 5px;
        }
        button:hover { background: #218838; }
        .alert { color: red; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="register-box">
    <h2>Đăng ký tài khoản</h2>

    <!-- Hiển thị thông báo -->
    <c:if test="${not empty alert}">
        <div class="alert">${alert}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="input-group">
            <i class="fa fa-user"></i>
            <input type="text" name="username" placeholder="Tên đăng nhập" required>
        </div>
        <div class="input-group">
            <i class="fa fa-envelope"></i>
            <input type="email" name="email" placeholder="Email" required>
        </div>
        <div class="input-group">
            <i class="fa fa-phone"></i>
            <input type="text" name="phone" placeholder="Số điện thoại" required>
        </div>
        <div class="input-group">
            <i class="fa fa-lock"></i>
            <input type="password" name="password" placeholder="Mật khẩu" required>
        </div>
        <div class="input-group">
            <i class="fa fa-lock"></i>
            <input type="password" name="confirm" placeholder="Nhập lại mật khẩu" required>
        </div>
        <button type="submit">Đăng ký</button>
    </form>
</div>
</body>
</html>
