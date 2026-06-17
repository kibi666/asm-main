<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quên Mật Khẩu - FPT Polytechnic</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding-bottom: 50px;
            background-color: #fff;
        }
        .forgot-container {
            max-width: 500px;
            margin: 50px auto;
            border: 1px solid #f26f21;
        }
        .forgot-header {
            background-color: #e6f2d9;
            padding: 15px;
            font-weight: bold;
            font-size: 18px;
            text-transform: uppercase;
            color: #000;
            border-bottom: 1px solid #f26f21;
        }
        .forgot-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        .form-group {
            display: flex;
            flex-direction: column;
        }
        .form-group label {
            text-transform: uppercase;
            margin-bottom: 8px;
            font-size: 15px;
            color: #000;
        }
        .form-group input {
            padding: 10px;
            border: 1px solid #f26f21;
            font-size: 14px;
        }
        .forgot-footer {
            background-color: #f2f2f2;
            padding: 15px;
            border-top: 1px solid #f26f21;
            display: flex;
            justify-content: flex-end;
        }
        .btn-retrieve {
            background-color: #f26f21;
            color: white;
            border: none;
            padding: 8px 30px;
            border-radius: 4px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            box-shadow: 1px 2px 4px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>

    <jsp:include page="menu.jsp" />

    <div class="forgot-container">
        <form action="forgot-password" method="POST">
            <div class="forgot-header">
                FORGOT PASSWORD
            </div>
            <div class="forgot-body">
                <div class="form-group">
                    <label>USERNAME?</label>
                    <input type="text" name="username" required>
                </div>
                <div class="form-group">
                    <label>EMAIL?</label>
                    <input type="email" name="email" required>
                </div>
            </div>
            <div class="forgot-footer">
                <button type="submit" class="btn-retrieve">Retrieve</button>
            </div>
        </form>
    </div>

</body>
</html>