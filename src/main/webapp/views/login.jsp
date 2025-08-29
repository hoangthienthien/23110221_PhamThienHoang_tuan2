<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .login-box {
            width: 400px; margin: 50px auto; padding: 20px;
            background: white; border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 { text-align: center; margin-bottom: 20px; }
        .input-group { margin-bottom: 15px; display: flex; align-items: center; }
        .input-group i { margin-right: 10px; color: #555; }
        input[type="text"], input[type="password"] {
            width: 100%; padding: 10px;
            border: 1px solid #ccc; border-radius: 5px;
        }
        button {
            width: 100%; padding: 10px;
            background: #007BFF; color: white; border: none; border-radius: 5px;
        }
        button:hover { background: #0056b3; }
        .alert { color: red; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="login-box">
    <h2>Đăng Nhập Vào Hệ Thống</h2>

    <c:if test="${not empty alert}">
        <div class="alert">${alert}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="input-group">
            <i class="fa fa-user"></i>
            <input type="text" name="username" placeholder="Tài khoản" required>
        </div>
        <div class="input-group">
            <i class="fa fa-lock"></i>
            <input type="password" name="password" placeholder="Mật khẩu" required>
        </div>
        <button type="submit">Đăng nhập</button>
    </form>
</div>
</body>
</html>
