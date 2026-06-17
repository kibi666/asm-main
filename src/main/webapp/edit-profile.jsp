<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chỉnh Sửa Hồ Sơ - Online Entertainment</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #f8f9fa; margin: 0; }
        .container { max-width: 500px; margin: 40px auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); border-top: 4px solid #f26f21; }
        h2 { text-align: center; color: #333; margin-bottom: 25px; text-transform: uppercase; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 8px; color: #555; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; box-sizing: border-box; font-size: 14px; transition: border-color 0.3s; }
        .form-group input:focus { border-color: #f26f21; outline: none; }
        /* Ô Username không cho sửa thì làm mờ đi */
        .form-group input[readonly] { background-color: #e9ecef; cursor: not-allowed; color: #6c757d; font-weight: bold; }
        .btn-update { width: 100%; padding: 12px; background-color: #f26f21; color: white; border: none; font-weight: bold; font-size: 16px; border-radius: 5px; cursor: pointer; transition: 0.3s; }
        .btn-update:hover { background-color: #d35400; }
        .msg { text-align: center; font-weight: bold; margin-bottom: 15px; }
        .msg.success { color: #28a745; }
        .msg.error { color: #dc3545; }
    </style>
</head>
<body>
    <jsp:include page="menu.jsp"></jsp:include>

    <div class="container">
        <h2>Thông Tin Tài Khoản</h2>
        
        <c:if test="${not empty message}">
            <div class="msg success">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="msg error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/edit-profile" method="POST">
            <div class="form-group">
                <label>Tên đăng nhập (ID)</label>
                <input type="text" value="${sessionScope.currentUser.id}" readonly>
            </div>
            
            <div class="form-group">
                <label>Họ và Tên</label>
                <input type="text" name="fullname" value="${sessionScope.currentUser.fullname}" required>
            </div>
            
            <div class="form-group">
                <label>Email liên hệ</label>
                <input type="email" name="email" value="${sessionScope.currentUser.email}" required>
            </div>

            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="password" value="${sessionScope.currentUser.password}" required>
            </div>

            <button type="submit" class="btn-update">LƯU THAY ĐỔI</button>
        </form>
    </div>
</body>
</html>