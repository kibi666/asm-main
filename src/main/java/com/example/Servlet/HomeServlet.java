package com.example.Servlet; 

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/index", "/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String pageStr = req.getParameter("page");
            int currentPage = 1;
            if (pageStr != null && !pageStr.isEmpty()) {
                currentPage = Integer.parseInt(pageStr);
            }
            
            int pageSize = 6; 

            // Chuyển hướng tới file JSP
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Lỗi tải dữ liệu trang chủ!");
            // Nếu bạn chưa có file error.jsp, có thể tạm thời redirect về trang chủ hoặc in ra lỗi
            // req.getRequestDispatcher("/views/error.jsp").forward(req, resp);
            resp.getWriter().println("Co loi xay ra: " + e.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Chuyển việc xử lý POST sang GET
        doGet(req, resp);
    }
}