<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<style>
    /* CSS cho Menu Admin */
    .admin-navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #1e1e2d; /* Màu xám đen nhám hiện đại */
        padding: 12px 40px;
        font-family: Arial, sans-serif;
        border-bottom: 3px solid #ff9800; /* Vệt cam FPT làm điểm nhấn ở đáy */
    }
    .admin-navbar .logo {
        font-size: 22px;
        font-weight: bold;
        color: #ff9800; /* Chữ cam sáng */
        text-decoration: none;
        letter-spacing: 2px;
    }
    .admin-navbar ul {
        list-style: none;
        display: flex;
        margin: 0;
        padding: 0;
    }
    .admin-navbar li {
        margin-left: 20px;
    }
    .admin-navbar a {
        text-decoration: none;
        color: #b5b5c3; /* Màu xám tro dịu mắt */
        font-weight: bold;
        font-size: 13px;
        padding: 8px 12px;
        border-radius: 4px;
        transition: 0.3s;
    }
    .admin-navbar a:hover, .admin-navbar a.active {
        color: #ffffff; /* Hover chữ sáng lên */
        background-color: rgba(255, 255, 255, 0.1);
    }
</style>

<nav class="admin-navbar">
    <a href="${pageContext.request.contextPath}/admin/admin-video.jsp" class="logo">ADMINISTRATION TOOL</a>
    <ul>
        <li><a href="${pageContext.request.contextPath}/index.jsp">HOME</a></li>
        <li><a href="admin-video.jsp">VIDEOS</a></li>
        <li><a href="admin-user.jsp">USERS</a></li>
        <li><a href="admin-report.jsp">REPORTS</a></li>
        <li><a href="${pageContext.request.contextPath}/logout" style="color: #ff5252;">LOGOUT</a></li>
    </ul>
</nav>