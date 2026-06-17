package com.example.Servlet;

import com.example.DAO.FavoriteDAO;
import com.example.Model.Favorite;
import com.example.Model.User;
import java.io.IOException;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/like")
public class LikeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Kiểm tra xem đã đăng nhập chưa
        User user = (User) request.getSession().getAttribute("currentUser");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Lấy ID video đang được bấm like
        String videoId = request.getParameter("id");
        
        FavoriteDAO dao = new FavoriteDAO();
        Favorite fav = new Favorite(null, user.getId(), videoId, new Date());
        
        // Gọi hàm Insert ở FavoriteDAO mình viết lúc nãy
        dao.insert(fav);
        
        // Thích xong thì load lại đúng trang vừa đứng
        String referer = request.getHeader("Referer");
        response.sendRedirect(referer != null ? referer : "index");
    }
}