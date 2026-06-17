<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Video - FPT Polytechnic</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding-bottom: 50px;
            background-color: #fff;
        }
        .container {
            display: flex;
            gap: 20px;
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
        }
        .main-content {
            flex: 7;
            border: 2px solid #f26f21;
            display: flex;
            flex-direction: column;
        }
        .video-player {
            padding: 10px;
            text-align: center;
        }
        .video-player iframe {
            width: 100%;
            height: 450px;
            border: 1px solid #ccc;
        }
        .video-info .title {
            background-color: #e6f2d9;
            padding: 12px 15px;
            font-weight: bold;
            font-size: 18px;
            color: #000;
            border-top: 2px solid #f26f21;
            border-bottom: 2px solid #f26f21;
        }
        .video-info .desc {
            padding: 15px;
            min-height: 100px;
            font-size: 15px;
            line-height: 1.5;
            color: #333;
        }
        .video-actions {
            background-color: #f2f2f2;
            padding: 10px 15px;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            border-top: 1px solid #ddd;
        }
        .btn {
            padding: 8px 25px;
            border: none;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            box-shadow: 1px 2px 4px rgba(0,0,0,0.3);
        }
        .btn-like {
            background-color: #337ab7;
        }
        .btn-share {
            background-color: #f0ad4e;
        }
        .sidebar {
            flex: 3;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .sidebar-item {
            display: flex;
            border: 1px solid #7ebd5a;
            background-color: #fff;
            height: 85px;
        }
        .sidebar-item .poster-container {
            flex: 4.5;
            border-right: 1px solid #7ebd5a;
            padding: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .sidebar-item .poster-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border: 1px solid #ccc;
        }
        .sidebar-item .info-container {
            flex: 5.5;
            padding: 10px 15px;
            display: flex;
            align-items: center;
        }
        .sidebar-item .info-container a {
            text-decoration: underline;
            text-underline-offset: 3px;
            color: #000;
            font-weight: bold;
            font-size: 14px;
        }
        .sidebar-item .info-container a:hover {
            color: #cc0000;
        }
    </style>
</head>
<body>

    <jsp:include page="menu.jsp" />

    <div class="container">
        <div class="main-content">
            <div class="video-player">
                <iframe src="https://www.youtube.com/embed/Ytet_bPiRCU" allowfullscreen></iframe>
            </div>
            <div class="video-info">
                <div class="title">Lâu ghê mới gặp</div>
                <div class="desc">
                    <strong>DESCRIPTION</strong><br><br>
                    Một tiểu phẩm hài hước cực kỳ thú vị mang lại nhiều tiếng cười.
                </div>
            </div>
            <div class="video-actions">
                <c:choose>
                    <c:when test="${empty sessionScope.currentUser}">
                        <a href="login.jsp" class="btn btn-like">Like</a>
                        <a href="login.jsp" class="btn btn-share">Share</a>
                    </c:when>
                    <c:otherwise>
                        <a href="like?id=Ytet_bPiRCU" class="btn btn-like">Like</a>
                        <a href="share.jsp?id=Ytet_bPiRCU" class="btn btn-share">Share</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="sidebar">
            <div class="sidebar-item">
                <div class="poster-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">
                        <img src="https://img.youtube.com/vi/Ytet_bPiRCU/mqdefault.jpg" alt="Poster">
                    </a>
                </div>
                <div class="info-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">Lâu ghê mới gặp</a>
                </div>
            </div>

            <div class="sidebar-item">
                <div class="poster-container">
                    <a href="detail.jsp?id=dQw4w9WgXcQ">
                        <img src="https://img.youtube.com/vi/dQw4w9WgXcQ/mqdefault.jpg" alt="Poster">
                    </a>
                </div>
                <div class="info-container">
                    <a href="detail.jsp?id=dQw4w9WgXcQ">Lời nói dối chân thật</a>
                </div>
            </div>
            
            <div class="sidebar-item">
                <div class="poster-container">
                    <a href="detail.jsp?id=kJQP7kiw5Fk">
                        <img src="https://img.youtube.com/vi/kJQP7kiw5Fk/mqdefault.jpg" alt="Poster">
                    </a>
                </div>
                <div class="info-container">
                    <a href="detail.jsp?id=kJQP7kiw5Fk">Hài kịch cuối năm</a>
                </div>
            </div>

            <div class="sidebar-item">
                <div class="poster-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">
                        <img src="https://img.youtube.com/vi/Ytet_bPiRCU/mqdefault.jpg" alt="Poster">
                    </a>
                </div>
                <div class="info-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">PSC-2026</a>
                </div>
            </div>

            <div class="sidebar-item">
                <div class="poster-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">
                        <img src="https://img.youtube.com/vi/Ytet_bPiRCU/mqdefault.jpg" alt="Poster">
                    </a>
                </div>
                <div class="info-container">
                    <a href="detail.jsp?id=Ytet_bPiRCU">Vlog Ngày Mới Của 20Days</a>
                </div>
            </div>

        </div>
    </div>

</body>
</html>