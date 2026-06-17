package com.example.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.example.DAO.UserDAO;
import com.example.Model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    // Bổ sung thêm doGet để khi gõ /register trên thanh địa chỉ nó mở form lên
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Cài đặt UTF-8 để không bị lỗi font tiếng Việt khi đăng ký
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // Hứng dữ liệu từ form register.jsp
        String id = request.getParameter("username");
        String pass = request.getParameter("password");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        
        // Mặc định đăng ký là User thường (Admin = false)
        User newUser = new User(id, pass, email, fullname, false);
        UserDAO dao = new UserDAO();
        
        // ÁP DỤNG TRY-CATCH CHO MÔ HÌNH JPA
        try {
            // Chạy lệnh insert, nếu êm xuôi thì đi tiếp xuống dưới
            dao.insert(newUser);
            
            // Đăng ký thành công -> Chuyển hướng sang trang đăng nhập
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            
        } catch (Exception e) {
            // Nếu bị văng lỗi (do trùng khóa chính ID đã tồn tại trong Database)
            e.printStackTrace();
            request.setAttribute("error", "Tên đăng nhập đã tồn tại!");
            
            // Giữ lại các thông tin vừa nhập để user không phải gõ lại từ đầu (trừ password)
            request.setAttribute("username", id);
            request.setAttribute("fullname", fullname);
            request.setAttribute("email", email);
            
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}