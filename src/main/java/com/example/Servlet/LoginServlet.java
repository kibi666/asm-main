package com.example.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.example.DAO.UserDAO;
import com.example.Model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // KHỞI ĐẦU: Hiển thị username và password đã ghi nhớ lên form (nếu có) 
        Cookie[] cookies = req.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("remembered_username".equals(cookie.getName())) {
                    req.setAttribute("savedUsername", cookie.getValue());
                }
                if ("remembered_password".equals(cookie.getName())) {
                    req.setAttribute("savedPassword", cookie.getValue());
                }
            }
        }
        // Đã sửa thành /login.jsp cho đúng với cây thư mục của bro
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Lấy dữ liệu từ form
            String id = req.getParameter("username"); 
            String password = req.getParameter("password");
            String remember = req.getParameter("remember"); 

            // Gọi thẳng xuống Database để kiểm tra (không dùng dữ liệu giả nữa)
            UserDAO dao = new UserDAO();
            
            // LƯU Ý: Nếu trong UserDAO của bro hàm tên là gì thì sửa ở đây cho giống nhé!
            // Ví dụ ở đây tui dùng tên hàm là checkLogin
            User user = dao.checkLogin(id, password);

            if (user != null) {
                // 1. Duy trì thông tin user vào session (Lưu nguyên object User để menu lấy được fullname)
                HttpSession session = req.getSession();
                session.setAttribute("currentUser", user); 

                // 2. Xử lý "Remember Me" bằng Cookie 
                if (remember != null) { 
                    Cookie userCookie = new Cookie("remembered_username", id);
                    Cookie passCookie = new Cookie("remembered_password", password);
                    userCookie.setMaxAge(60 * 60 * 24 * 30); // Lưu 30 ngày
                    passCookie.setMaxAge(60 * 60 * 24 * 30);
                    resp.addCookie(userCookie);
                    resp.addCookie(passCookie);
                } else { 
                    Cookie userCookie = new Cookie("remembered_username", "");
                    Cookie passCookie = new Cookie("remembered_password", "");
                    userCookie.setMaxAge(0); // Xóa cookie lập tức
                    passCookie.setMaxAge(0);
                    resp.addCookie(userCookie);
                    resp.addCookie(passCookie);
                }

                // 3. Trở về trang được yêu cầu bảo mật trước đó (nếu có) 
                String secureUri = (String) session.getAttribute("secureUri");
                if (secureUri != null) {
                    session.removeAttribute("secureUri");
                    resp.sendRedirect(secureUri);
                } else {
                    // Mặc định về Trang chủ
                    resp.sendRedirect(req.getContextPath() + "/index");
                }
            } else {
                // Đăng nhập sai
                req.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu!");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Lỗi hệ thống CSDL!");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}