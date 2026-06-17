<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Báo Cáo Thống Kê - Admin</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding-bottom: 50px; background-color: #fff; }
        .admin-container { width: 90%; max-width: 1000px; margin: 30px auto; border: 1px solid #f26f21; }
        .admin-header { background-color: #e6f2d9; padding: 15px; font-weight: bold; font-size: 18px; text-transform: uppercase; border-bottom: 1px solid #f26f21; }
        
        /* Hệ thống Tabs không cần JS */
        .admin-tabs { display: flex; background-color: #f2f2f2; border-bottom: 1px solid #f26f21; }
        .admin-tabs .tab { padding: 15px 25px; font-weight: bold; color: #333; text-decoration: none; text-transform: uppercase; border-right: 1px solid #ccc; }
        .admin-tabs .tab.active { background-color: #e6f2d9; border-bottom: 2px solid #e6f2d9; margin-bottom: -1px; }

        .admin-body { padding: 20px; }
        .filter-bar { margin-bottom: 20px; display: flex; gap: 10px; align-items: center; }
        .filter-bar select { padding: 8px; font-size: 14px; border: 1px solid #f26f21; min-width: 250px; }
        .btn-filter { background-color: #337ab7; color: white; border: none; padding: 8px 20px; font-weight: bold; cursor: pointer; border-radius: 4px; }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        table th, table td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        table th { background-color: #e6f2d9; font-weight: bold; }
        table tr:nth-child(even) { background-color: #f9f9f9; }
    </style>
</head>
<body>
    <jsp:include page="menu-admin.jsp" />

    <div class="admin-container">
        <div class="admin-header">REPORT MANAGEMENT</div>
        
        <div class="admin-tabs">
            <a href="admin-report.jsp?tab=fav" class="tab ${param.tab == 'fav' || empty param.tab ? 'active' : ''}">Favorites</a>
            <a href="admin-report.jsp?tab=favUsers" class="tab ${param.tab == 'favUsers' ? 'active' : ''}">Favorite Users</a>
            <a href="admin-report.jsp?tab=share" class="tab ${param.tab == 'share' ? 'active' : ''}">Shared Friends</a>
        </div>

        <div class="admin-body">
            <c:choose>
                <%-- NẾU LÀ TAB 2: FAVORITE USERS --%>
                <c:when test="${param.tab == 'favUsers'}">
                    <form class="filter-bar" action="admin-report.jsp" method="GET">
                        <input type="hidden" name="tab" value="favUsers">
                        <label style="font-weight: bold;">Video Title:</label>
                        <select name="videoId">
                            <option value="V001">Lâu ghê mới gặp</option>
                            <option value="V002">Lời nói dối chân thật</option>
                        </select>
                        <button type="submit" class="btn-filter">Report</button>
                    </form>
                    <table>
                        <thead>
                            <tr><th>Username</th><th>Fullname</th><th>Email</th><th>Favorite Date</th></tr>
                        </thead>
                        <tbody>
                            <tr><td>TeoNV</td><td>Nguyễn Văn Tèo</td><td>teonv@gmail.com</td><td>28/05/2026</td></tr>
                        </tbody>
                    </table>
                </c:when>
                
                <%-- NẾU LÀ TAB 3: SHARED FRIENDS --%>
                <c:when test="${param.tab == 'share'}">
                    <form class="filter-bar" action="admin-report.jsp" method="GET">
                        <input type="hidden" name="tab" value="share">
                        <label style="font-weight: bold;">Video Title:</label>
                        <select name="videoId">
                            <option value="V001">Lâu ghê mới gặp</option>
                            <option value="V002">Lời nói dối chân thật</option>
                        </select>
                        <button type="submit" class="btn-filter">Report</button>
                    </form>
                    <table>
                        <thead>
                            <tr><th>Sender Name</th><th>Sender Email</th><th>Receiver Email</th><th>Sent Date</th></tr>
                        </thead>
                        <tbody>
                            <tr><td>Nguyễn Văn Tèo</td><td>teonv@gmail.com</td><td>anhbanthan@gmail.com</td><td>28/05/2026</td></tr>
                        </tbody>
                    </table>
                </c:when>

                <%-- MẶC ĐỊNH LÀ TAB 1: FAVORITES --%>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr><th>Video Title</th><th>Favorite Count</th><th>Latest Date</th><th>Oldest Date</th></tr>
                        </thead>
                        <tbody>
                            <tr><td>Lâu ghê mới gặp</td><td>15</td><td>28/05/2026</td><td>01/01/2026</td></tr>
                            <tr><td>Lời nói dối chân thật</td><td>8</td><td>20/05/2026</td><td>15/02/2026</td></tr>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>