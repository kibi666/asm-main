package com.example.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Xóa thông tin User khỏi Session
        HttpSession session = request.getSession();
        session.removeAttribute("currentUser");
        // Hoặc dùng session.invalidate(); để xóa sạch sành sanh
        
        // Đá về trang chủ
        response.sendRedirect("index");
    }
}