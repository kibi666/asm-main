<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng Ký - Online Entertainment</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .auth-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 400px; }
        .auth-container h2 { text-align: center; color: #333; margin-top: 0; margin-bottom: 25px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 5px; color: #555; }
        .form-group input[type="text"], .form-group input[type="password"], .form-group input[type="email"] { 
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; 
        }
        .btn-register { width: 100%; padding: 12px; background-color: #5cb85c; color: white; border: none; font-weight: bold; font-size: 16px; border-radius: 4px; cursor: pointer; margin-top: 10px;}
        .btn-register:hover { background-color: #4cae4c; }
        .msg { text-align: center; margin-bottom: 15px; font-weight: bold; color: green; }
    </style>
</head>
<body>
    <div class="auth-container">
        <h2>REGISTRATION</h2>
        
        <div class="msg">${message}</div> <form action="${pageContext.request.contextPath}/register" method="POST">
            <div class="form-group">
                <label>USERNAME?</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>PASSWORD?</label>
                <input type="password" name="password" required>
            </div>
            <div class="form-group">
                <label>FULLNAME?</label>
                <input type="text" name="fullname" required>
            </div>
            <div class="form-group">
                <label>EMAIL ADDRESS?</label>
                <input type="email" name="email" required>
            </div>
            <button type="submit" class="btn-register">Sign Up</button>
        </form>
    </div>
</body>
</html>