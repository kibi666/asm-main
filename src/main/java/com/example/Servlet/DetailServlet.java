package com.example.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.example.DAO.VideoDAO;
import com.example.Model.Video;

@WebServlet("/detail")
public class DetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy ID video trên thanh địa chỉ URL
        String id = request.getParameter("id");
        
        VideoDAO dao = new VideoDAO();
        Video video = dao.findById(id);
        
        // Ném dữ liệu video sang JSP
        request.setAttribute("video", video);
        request.getRequestDispatcher("/detail.jsp").forward(request, response);
    }
}