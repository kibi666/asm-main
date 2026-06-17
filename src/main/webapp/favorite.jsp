<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Video Yêu Thích - FPT Polytechnic</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding-bottom: 50px; }
        .container { width: 90%; max-width: 1100px; margin: 0 auto; margin-top: 30px; }
        .page-title { text-align: center; color: #f26f21; text-transform: uppercase; margin-bottom: 30px; }
        
        .video-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; }
        
        .card { 
            border: 2px solid #f26f21; 
            display: flex; 
            flex-direction: column; 
            height: 100%; 
        }
        
        .card-poster { padding: 15px; text-align: center; }
        
        .card-poster img { 
            width: 100%; 
            height: 180px; 
            object-fit: cover; 
            border: 1px solid #f26f21; 
            cursor: pointer; 
            display: block; 
        }
        
        .card-title { 
            background-color: #e6f2d9; 
            padding: 10px 15px; 
            font-weight: bold; 
            font-size: 16px; 
            color: #000; 
            border-top: 2px solid #f26f21; 
            border-bottom: 2px solid #f26f21; 
            flex-grow: 1; 
        }
        
        .card-actions { padding: 10px 15px; display: flex; justify-content: flex-end; gap: 10px; }
        
        .btn { padding: 6px 15px; border: none; border-radius: 4px; color: white; font-weight: bold; cursor: pointer; text-decoration: none; display: inline-block; box-shadow: 1px 2px 4px rgba(0,0,0,0.3); }
        .btn-unlike { background-color: #337ab7; }
        .btn-share { background-color: #f0ad4e; }
        
        /* Cảnh báo khi chưa đăng nhập */
        .alert-login { text-align: center; padding: 50px; font-size: 18px; color: #cc0000; border: 1px dashed #cc0000; background-color: #fff9f9; }
    </style>
</head>
<body>

    <jsp:include page="menu.jsp" />

    <div class="container">
        <h2 class="page-title">MY FAVORITE VIDEOS</h2>

        <c:choose>
            <c:when test="${empty sessionScope.currentUser}">
                <div class="alert-login">
                    Bạn cần <a href="login.jsp">Đăng nhập</a> để xem danh sách video yêu thích!
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="video-grid">
                    
                    <div class="card">
                        <div class="card-poster">
                            <a href="detail.jsp?id=Ytet_bPiRCU">
                                <img src="https://img.youtube.com/vi/Ytet_bPiRCU/mqdefault.jpg" alt="Poster">
                            </a>
                        </div>
                        <div class="card-title">Lâu ghê mới gặp</div>
                        <div class="card-actions">
                            <a href="unlike?id=Ytet_bPiRCU" class="btn btn-unlike">Unlike</a>
                            <a href="share.jsp?id=Ytet_bPiRCU" class="btn btn-share">Share</a>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-poster">
                            <a href="detail.jsp?id=dQw4w9WgXcQ">
                                <img src="https://img.youtube.com/vi/dQw4w9WgXcQ/mqdefault.jpg" alt="Poster">
                            </a>
                        </div>
                        <div class="card-title">Lời nói dối chân thật</div>
                        <div class="card-actions">
                            <a href="unlike?id=dQw4w9WgXcQ" class="btn btn-unlike">Unlike</a>
                            <a href="share.jsp?id=dQw4w9WgXcQ" class="btn btn-share">Share</a>
                        </div>
                    </div>
                    
                </div>
            </c:otherwise>
        </c:choose>
        
    </div>

</body>
</html>