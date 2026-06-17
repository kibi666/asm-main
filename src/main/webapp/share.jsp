<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Share Video - FPT Polytechnic</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding-bottom: 50px;
            background-color: #fff;
        }
        .share-container {
            width: 500px;
            margin: 50px auto;
        }
        .share-header {
            background-color: #e6f2d9;
            border: 1px solid #f26f21;
            padding: 15px;
            font-weight: bold;
            font-size: 18px;
            color: #000;
            text-transform: uppercase;
        }
        .share-body {
            border-left: 1px solid #f26f21;
            border-right: 1px solid #f26f21;
            padding: 20px;
        }
        .share-body label {
            font-size: 16px;
            text-transform: uppercase;
            color: #333;
            display: block;
            margin-bottom: 10px;
        }
        .share-body input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #f26f21;
            box-sizing: border-box;
            font-size: 14px;
        }
        .share-footer {
            background-color: #f2f2f2;
            border: 1px solid #f26f21;
            padding: 15px;
            display: flex;
            justify-content: flex-end;
        }
        .btn-send {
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

    <div class="share-container">
        <form action="share" method="POST">
            <input type="hidden" name="videoId" value="${param.id}">
            
            <div class="share-header">
                SEND VIDEO TO YOUR FRIEND
            </div>
            <div class="share-body">
                <label>YOUR FRIEND'S EMAIL?</label>
                <input type="text" name="emails" required placeholder="Nhập email, cách nhau bằng dấu phẩy...">
            </div>
            <div class="share-footer">
                <button type="submit" class="btn-send">Send</button>
            </div>
        </form>
    </div>
</body>
</html>