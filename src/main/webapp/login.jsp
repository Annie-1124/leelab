<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>大俠登入 - 逆水寒論壇</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body style="background-color: #f4f7f6;">
    <div class="container mt-5">
        <div class="card p-4 mx-auto shadow" style="max-width: 400px; border-radius: 15px;">
            <h3 class="text-center mb-4">江湖登入</h3>
            <form action="checkLogin.jsp" method="post">
                <div class="mb-3">
                    <label class="form-label">帳號</label>
                    <input type="text" name="uId" class="form-control" placeholder="請輸入帳號" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">密碼</label>
                    <input type="password" name="uPwd" class="form-control" placeholder="請輸入密碼" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">登入江湖</button>
                <div class="text-center mt-3">
                    <a href="register.jsp">還沒有帳號？點我註冊</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>