<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Trang Chủ - FPT Polytechnic</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding-bottom: 50px; }
        
        /* Căn giữa nội dung trang */
        .container { width: 90%; max-width: 1100px; margin: 0 auto; }
        
        /* Tiêu đề góc trái */
        .page-title { color: #f26f21; font-weight: 900; font-size: 22px; margin: 20px 0; }

        /* Bố cục Lưới 3 cột */
        .video-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        /* Styling cho từng thẻ Video (Khớp màu Layout) */
        .card {
            border: 2px solid #f26f21; /* Viền cam */
            background-color: #fff;
            display: flex;
            flex-direction: column;
        }
        
        .card-poster {
            padding: 15px;
            text-align: center;
        }
        
        .card-poster img {
            width: 100%;
            border: 1px solid #f26f21; /* Viền cam mỏng quanh ảnh */
            cursor: pointer; /* Đổi chuột thành hình bàn tay để báo hiệu bấm được */
            display: block;
        }

        .card-title {
            background-color: #e6f2d9; /* Nền xanh lục nhạt */
            padding: 10px 15px;
            font-weight: bold;
            font-size: 16px;
            color: #000;
            border-top: 2px solid #f26f21;
            border-bottom: 2px solid #f26f21;
        }

        .card-actions {
            padding: 10px 15px;
            display: flex;
            justify-content: flex-end; /* Đẩy nút sang phải */
            gap: 10px;
        }

        /* Nút bấm Like & Share */
        .btn {
            padding: 6px 15px;
            border: none;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 1px 2px 4px rgba(0,0,0,0.3);
        }
        .btn-like { background-color: #5cb85c; }
        .btn-share { background-color: #f0ad4e; }

        /* Nút phân trang */
        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            gap: 10px;
        }
        .page-btn {
            background-color: #a6a6a6;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            font-size: 16px;
            box-shadow: inset -1px -2px 5px rgba(0,0,0,0.2);
        }
        .page-btn:hover { background-color: #8c8c8c; }
    </style>
</head>
<body>

    <jsp:include page="menu.jsp" />

    <div class="container">
        <div class="page-title">FPT POLYTECHNIC</div>

        <div class="video-grid">
            
            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=Ytet_bPiRCU">
                        <img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster">
                    </a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like" onclick="location.href='like?id=Ytet_bPiRCU'">Like</button>
                    <button class="btn btn-share" onclick="location.href='share.jsp?id=Ytet_bPiRCU'">Share</button>
                </div>
            </div>

            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=vid2"><img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster"></a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like">Like</button>
                    <button class="btn btn-share">Share</button>
                </div>
            </div>

            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=vid3"><img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster"></a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like">Like</button>
                    <button class="btn btn-share">Share</button>
                </div>
            </div>

            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=vid4"><img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster"></a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like">Like</button>
                    <button class="btn btn-share">Share</button>
                </div>
            </div>

            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=vid5"><img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster"></a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like">Like</button>
                    <button class="btn btn-share">Share</button>
                </div>
            </div>

            <div class="card">
                <div class="card-poster">
                    <a href="detail.jsp?id=vid6"><img src="https://via.placeholder.com/300x160.png?text=POSTER" alt="Poster"></a>
                </div>
                <div class="card-title">Video Title</div>
                <div class="card-actions">
                    <button class="btn btn-like">Like</button>
                    <button class="btn btn-share">Share</button>
                </div>
            </div>

        </div>

        <div class="pagination">
            <button class="page-btn"> |&lt; </button>
            <button class="page-btn"> &lt;&lt; </button>
            <button class="page-btn"> &gt;&gt; </button>
            <button class="page-btn"> &gt;| </button>
        </div>
    </div>

</body>
</html>