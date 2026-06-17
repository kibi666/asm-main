<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* Reset & Cấu hình Navbar hiện đại */
    .navbar {
        background-color: #ffffff; /* Nền trắng thanh lịch */
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 40px;
        height: 70px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05); /* Đổ bóng siêu mượt */
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin-bottom: 30px;
        border-bottom: 3px solid #f26f21; /* Viền đáy màu Cam FPT */
    }

    /* Logo Brand */
    .nav-brand a {
        color: #f26f21; /* Cam FPT */
        font-size: 24px;
        font-weight: 800;
        text-decoration: none;
        letter-spacing: 1.5px;
        transition: opacity 0.3s ease;
    }
    .nav-brand a:hover {
        opacity: 0.8;
    }

    /* Nhóm menu chính */
    .nav-menu {
        list-style: none;
        margin: 0;
        padding: 0;
        display: flex;
        align-items: center;
        height: 100%;
    }

    .nav-menu > li {
        height: 100%;
        display: flex;
        align-items: center;
        position: relative; 
        margin-left: 10px;
    }

    .nav-menu > li > a {
        color: #4a4a4a; /* Xám đen sang trọng */
        text-decoration: none;
        font-weight: 600;
        font-size: 15px;
        text-transform: uppercase;
        padding: 0 20px;
        height: 100%;
        display: flex;
        align-items: center;
        transition: color 0.3s ease, background-color 0.3s ease;
        border-radius: 4px;
    }

    /* Rê chuột vào menu chính */
    .nav-menu > li > a:hover {
        color: #f26f21; /* Chữ chuyển cam */
        background-color: #fff4ed; /* Nền cam nhạt */
    }

    /* Khu vực Dropdown (Menu con xổ xuống) */
    .dropdown-content {
        visibility: hidden;
        opacity: 0;
        position: absolute;
        top: 85px; /* Hiệu ứng trượt từ dưới lên */
        right: 0;
        background-color: #ffffff;
        min-width: 220px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        z-index: 1000;
        border-radius: 8px;
        overflow: hidden;
        transition: all 0.3s ease; /* Animation mượt mà */
        border: 1px solid #f0f0f0;
    }

    /* Kích hoạt Dropdown khi hover */
    .nav-menu > li:hover .dropdown-content {
        visibility: visible;
        opacity: 1;
        top: 70px; /* Khớp với chiều cao navbar */
    }

    /* Item trong Dropdown */
    .dropdown-content a {
        color: #555555 !important;
        padding: 14px 22px;
        text-decoration: none;
        display: block;
        font-size: 15px;
        font-weight: 500 !important;
        border-bottom: 1px solid #f9f9f9;
        transition: all 0.3s ease;
    }

    .dropdown-content a:last-child {
        border-bottom: none;
    }

    /* Hiệu ứng hover trong Dropdown */
    .dropdown-content a:hover {
        background-color: #fff4ed;
        color: #f26f21 !important;
        padding-left: 28px; /* Đẩy chữ sang phải một chút nhìn rất nghệ */
    }

    /* Nút Logoff đỏ nổi bật */
    .dropdown-content a.text-danger {
        color: #e74c3c !important;
    }
    .dropdown-content a.text-danger:hover {
        background-color: #fceceb;
    }

    /* ---- CSS CỤC ĐẾM NGƯỜI ONLINE ---- */
    .online-badge {
        position: fixed; /* Neo cứng trên màn hình */
        bottom: 20px;
        right: 20px;
        background-color: #1e1e2d; /* Nền xám đen cool ngầu */
        color: #ffffff;
        padding: 10px 20px;
        border-radius: 50px;
        font-family: Arial, sans-serif;
        font-size: 14px;
        font-weight: bold;
        box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        z-index: 9999; /* Luôn nổi lên trên cùng */
        display: flex;
        align-items: center;
        gap: 10px;
        border: 1px solid #333;
    }

    /* Hiệu ứng chấm xanh nhấp nháy như thật */
    .live-dot {
        width: 12px;
        height: 12px;
        background-color: #00ff00; 
        border-radius: 50%;
        animation: blink 1.5s infinite; /* Gọi animation nhấp nháy */
        box-shadow: 0 0 8px #00ff00;
    }

    @keyframes blink {
        0% { opacity: 1; transform: scale(1); }
        50% { opacity: 0.4; transform: scale(0.8); }
        100% { opacity: 1; transform: scale(1); }
    }
</style>

<nav class="navbar">
    <div class="nav-brand">
        <a href="${pageContext.request.contextPath}/index.jsp">ONLINE ENTERTAINMENT</a>
    </div>
    
    <ul class="nav-menu">
        <li><a href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/favorite.jsp">My Favorites</a></li>
        
        <li>
            <a href="#">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        Chào, ${sessionScope.currentUser.fullname} &#9662;
                    </c:when>
                    <c:otherwise>
                        My Account &#9662;
                    </c:otherwise>
                </c:choose>
            </a>
            
            <div class="dropdown-content">
                <c:choose>
                    <c:when test="${empty sessionScope.currentUser}">
                        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
                        <a href="${pageContext.request.contextPath}/forgot-password.jsp">Forgot Password</a>
                        <a href="${pageContext.request.contextPath}/register.jsp">Registration</a>
                    </c:when>
                    
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/edit-profile">Edit Profile</a>
                        <a href="${pageContext.request.contextPath}/change-password.jsp">Change Password</a>
                        <a href="${pageContext.request.contextPath}/logout" class="text-danger">Logoff</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </li>
    </ul>
</nav>

<div class="online-badge">
    <div class="live-dot"></div>
    Đang Online: ${applicationScope.onlineCount != null ? applicationScope.onlineCount : 1}
</div>