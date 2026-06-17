package com.example.Filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.example.Model.User;

//@WebFilter("/admin/*") nghĩa là bộ lọc này sẽ đứng chặn
// TẤT CẢ các đường dẫn bắt đầu bằng chữ /admin/
@WebFilter("/admin/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        // Lấy thông tin user đang đăng nhập từ Session
        User user = (User) session.getAttribute("currentUser");

        //Kiểm tra xem user có tồn tại và có phải là Admin không
        if (user == null || !user.isAdmin()) {
            // [GIẢI THÍCH 3]: Nếu chưa đăng nhập hoặc chỉ là User thường
            // -> Ghi nhớ lại cái trang họ đang định vào để xíu đăng nhập xong trả về
            session.setAttribute("secureUri", req.getRequestURI());
            
            // -> Đá văng ra ngoài trang Login (dùng req.getContextPath() để trỏ về thư mục gốc)
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        } else {
            // [GIẢI THÍCH 4]: Nếu đúng là Admin -> Mở cổng cho đi tiếp vào file JSP/Servlet
            chain.doFilter(request, response);
        }
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}
}