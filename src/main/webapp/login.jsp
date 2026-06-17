<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng Nhập - Online Entertainment</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .auth-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 350px; }
        .auth-container h2 { text-align: center; color: #333; margin-top: 0; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 5px; color: #555; }
        .form-group input[type="text"], .form-group input[type="password"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .checkbox-group { margin-bottom: 20px; color: #555; }
        .btn-login { width: 100%; padding: 10px; background-color: #ff9900; color: white; border: none; font-weight: bold; font-size: 16px; border-radius: 4px; cursor: pointer; }
        .btn-login:hover { background-color: #e68a00; }
        .error-msg { color: red; font-size: 14px; text-align: center; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="auth-container">
        <h2>LOGIN</h2>
        <div class="error-msg">${error}</div> 
        
        <form action="${pageContext.request.contextPath}/login" method="POST">
            <div class="form-group">
                <label>USERNAME?</label>
                <input type="text" name="username" value="${savedUsername}" required>
            </div>
            <div class="form-group">
                <label>PASSWORD?</label>
                <input type="password" name="password" value="${savedPassword}" required>
            </div>
            <div class="checkbox-group">
                <label><input type="checkbox" name="remember" value="true"> REMEMBER ME?</label>
            </div>
            <button type="submit" class="btn-login">Login</button>
        </form>
    </div>
</body>
</html>