<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Người Dùng - Admin</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding-bottom: 50px;
            background-color: #fff;
        }
        
        .admin-container {
            width: 90%;
            max-width: 900px;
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
        
        /* Khung Form nhập liệu */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px 40px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            font-weight: bold;
            margin-bottom: 5px;
            font-size: 14px;
            text-transform: uppercase;
        }
        
        .form-group input {
            padding: 10px;
            border: 1px solid #f26f21;
            font-size: 14px;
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
            margin-top: 10px;
        }

        /* Nút bấm CRUD */
        .action-btns {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 25px;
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

        /* CSS cho Bảng User List */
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
            <a href="admin-user.jsp?tab=edit" class="tab ${empty param.tab or param.tab == 'edit' ? 'active' : ''}">USER EDITION</a>
            <a href="admin-user.jsp?tab=list" class="tab ${param.tab == 'list' ? 'active' : ''}">USER LIST</a>
        </div>

        <div class="admin-body">
            <c:choose>
                <%-- NẾU BẤM SANG TAB USER LIST --%>
                <c:when test="${param.tab == 'list'}">
                    <table>
                        <thead>
                            <tr>
                                <th>Username</th>
                                <th>Fullname</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>TeoNV</td>
                                <td>Nguyễn Văn Tèo</td>
                                <td>teonv@gmail.com</td>
                                <td>User</td>
                                <td><a href="admin-user.jsp?tab=edit&id=TeoNV" class="action-link">Edit</a></td>
                            </tr>
                            <tr>
                                <td>Admin01</td>
                                <td>Quản Trị Viên</td>
                                <td>admin@fpt.edu.vn</td>
                                <td style="color: red; font-weight: bold;">Admin</td>
                                <td><a href="admin-user.jsp?tab=edit&id=Admin01" class="action-link">Edit</a></td>
                            </tr>
                        </tbody>
                    </table>
                </c:when>

                <%-- MẶC ĐỊNH LÀ TAB USER EDITION --%>
                <c:otherwise>
                    <form action="admin-user" method="POST">
                        <div class="form-grid">
                            <div class="form-group">
                                <label>Username?</label>
                                <input type="text" name="id" value="TeoNV" readonly>
                            </div>
                            <div class="form-group">
                                <label>Password?</label>
                                <input type="password" name="password" value="******">
                            </div>
                            <div class="form-group">
                                <label>Fullname?</label>
                                <input type="text" name="fullname" value="Nguyễn Văn Tèo">
                            </div>
                            <div class="form-group">
                                <label>Email Address?</label>
                                <input type="email" name="email" value="teonv@gmail.com">
                            </div>
                            
                            <div class="form-group" style="grid-column: span 2;">
                                <label>Role?</label>
                                <div class="radio-group">
                                    <label><input type="radio" name="admin" value="false" checked> User</label>
                                    <label><input type="radio" name="admin" value="true"> Admin</label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="action-btns">
                            <button type="submit" name="action" value="create" class="btn btn-create">Create</button>
                            <button type="submit" name="action" value="update" class="btn btn-update">Update</button>
                            <button type="submit" name="action" value="delete" class="btn btn-delete">Delete</button>
                            <button type="reset" class="btn btn-reset">Reset</button>
                        </div>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</body>
</html>