package com.example.Listener;

import javax.servlet.ServletContext;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

//Thẻ @WebListener giúp Server tự động nhận diện file này lúc khởi động
@WebListener
public class AppListener implements HttpSessionListener {

    // Hàm này tự động chạy khi một User mới truy cập web (Tạo Session mới)
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        //Lấy Application Scope (ServletContext - dùng chung cho toàn Server)
        ServletContext app = se.getSession().getServletContext();
        
        // Lấy con số đang đếm hiện tại, nếu chưa có thì gán bằng 0
        Integer onlineCount = (Integer) app.getAttribute("onlineCount");
        if (onlineCount == null) {
            onlineCount = 0;
        }
        
        // Cộng lên 1 và lưu lại vào Application Scope
        app.setAttribute("onlineCount", onlineCount + 1);
    }

    // Hàm này tự động chạy khi User tắt trình duyệt hoặc Session hết hạn (Mặc định 30 phút)
    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        ServletContext app = se.getSession().getServletContext();
        Integer onlineCount = (Integer) app.getAttribute("onlineCount");
        
        // Trừ đi 1
        if (onlineCount != null && onlineCount > 0) {
            app.setAttribute("onlineCount", onlineCount - 1);
        }
    }
}