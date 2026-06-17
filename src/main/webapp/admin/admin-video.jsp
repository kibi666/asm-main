<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Video - Admin</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding-bottom: 50px;
            background-color: #fff;
        }
        
        .admin-container {
            width: 90%;
            max-width: 1000px;
            margin: 30px auto;
            border: 1px solid #f26f21;
        }
        
        /* Menu Tabs */
        .admin-tabs {
            display: flex;
            background-color: #f2f2f2;
            border-bottom: 1px solid #f26f21;
        }
        
        .admin-tabs .tab {
            padding: 15px 25px;
            font-weight: bold;
            color: #333;
            text-decoration: none;
            text-transform: uppercase;
            border-right: 1px solid #ccc;
        }
        
        .admin-tabs .tab.active {
            background-color: #e6f2d9;
            color: #000;
            border-bottom: 2px solid #e6f2d9;
            margin-bottom: -1px;
        }

        .admin-body {
            padding: 30px;
        }

        /* Bố cục Form Video: Trái Ảnh - Phải Form */
        .video-layout {
            display: flex;
            gap: 30px;
        }
        
        .poster-box {
            flex: 3;
            text-align: center;
        }
        
        .poster-box img {
            width: 100%;
            height: auto;
            border: 1px solid #ccc;
            object-fit: cover;
            padding: 5px;
        }
        
        .form-box {
            flex: 7;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        /* Cột kéo dài 2 ô cho phần Mô tả */
        .full-width {
            grid-column: span 2;
        }
        
        .form-group label {
            font-weight: bold;
            margin-bottom: 5px;
            font-size: 14px;
            text-transform: uppercase;
        }
        
        .form-group input, .form-group textarea {
            padding: 10px;
            border: 1px solid #f26f21;
            font-size: 14px;
        }
        
        .form-group textarea {
            resize: vertical;
            height: 80px;
        }
        
        .form-group input[readonly] {
            background-color: #eee;
            cursor: not-allowed;
            color: #666;
        }
        
        .radio-group {
            display: flex;
            gap: 20px;
            align-items: center;
            height: 100%;
        }

        /* Nút bấm CRUD */
        .action-btns {
            grid-column: span 2;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 15px;
            border-top: 1px dashed #ccc;
            padding-top: 20px;
        }
        
        .btn {
            padding: 8px 25px;
            border: none;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 1px 2px 4px rgba(0,0,0,0.3);
            font-size: 15px;
        }
        
        .btn-create {
            background-color: #337ab7;
        }
        
        .btn-update {
            background-color: #f0ad4e;
        }
        
        .btn-delete {
            background-color: #d9534f;
        }
        
        .btn-reset {
            background-color: #5bc0de;
        }

        /* CSS cho Bảng Video List */
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        table th, table td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: left;
        }
        
        table th {
            background-color: #e6f2d9;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 14px;
        }
        
        table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        .action-link {
            color: #337ab7;
            text-decoration: none;
            font-weight: bold;
        }
        
        .action-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <jsp:include page="menu-admin.jsp" />

    <div class="admin-container">
        <div class="admin-tabs">
            <a href="admin-video.jsp?tab=edit" class="tab ${empty param.tab or param.tab == 'edit' ? 'active' : ''}">VIDEO EDITION</a>
            <a href="admin-video.jsp?tab=list" class="tab ${param.tab == 'list' ? 'active' : ''}">VIDEO LIST</a>
        </div>

        <div class="admin-body">
            <c:choose>
                <%-- TAB 2: VIDEO LIST --%>
                <c:when test="${param.tab == 'list'}">
                    <table>
                        <thead>
                            <tr>
                                <th>Youtube ID</th>
                                <th>Video Title</th>
                                <th>View Count</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Ytet_bPiRCU</td>
                                <td>Lâu ghê mới gặp</td>
                                <td>150</td>
                                <td style="color: green; font-weight: bold;">Active</td>
                                <td><a href="admin-video.jsp?tab=edit&id=Ytet_bPiRCU" class="action-link">Edit</a></td>
                            </tr>
                            <tr>
                                <td>dQw4w9WgXcQ</td>
                                <td>Lời nói dối chân thật</td>
                                <td>999</td>
                                <td style="color: red; font-weight: bold;">Inactive</td>
                                <td><a href="admin-video.jsp?tab=edit&id=dQw4w9WgXcQ" class="action-link">Edit</a></td>
                            </tr>
                        </tbody>
                    </table>
                </c:when>

                <%-- TAB 1: VIDEO EDITION (MẶC ĐỊNH) --%>
                <c:otherwise>
                    <div class="video-layout">
                        <div class="poster-box">
                            <img src="https://img.youtube.com/vi/Ytet_bPiRCU/mqdefault.jpg" alt="Video Poster" onerror="this.src='https://via.placeholder.com/300x200.png?text=Poster'">
                        </div>
                        
                        <form action="admin-video" method="POST" class="form-box">
                            <div class="form-group">
                                <label>Youtube ID?</label>
                                <input type="text" name="id" value="Ytet_bPiRCU">
                            </div>
                            
                            <div class="form-group">
                                <label>Video Title?</label>
                                <input type="text" name="title" value="Lâu ghê mới gặp">
                            </div>
                            
                            <div class="form-group">
                                <label>View Count?</label>
                                <input type="number" name="views" value="150" readonly>
                            </div>
                            
                            <div class="form-group">
                                <label>Status?</label>
                                <div class="radio-group">
                                    <label><input type="radio" name="active" value="true" checked> Active</label>
                                    <label><input type="radio" name="active" value="false"> Inactive</label>
                                </div>
                            </div>
                            
                            <div class="form-group full-width">
                                <label>Description?</label>
                                <textarea name="description">Đây là mô tả của video.</textarea>
                            </div>
                            
                            <div class="action-btns">
                                <button type="submit" name="action" value="create" class="btn btn-create">Create</button>
                                <button type="submit" name="action" value="update" class="btn btn-update">Update</button>
                                <button type="submit" name="action" value="delete" class="btn btn-delete">Delete</button>
                                <button type="reset" class="btn btn-reset">Reset</button>
                            </div>
                        </form>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</body>
</html>