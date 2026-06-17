package com.example.Servlet;

import com.example.DAO.UserDAO;
import com.example.Model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/edit-profile")
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Khi người dùng bấm nút trên menu, nó chạy vào đây để mở giao diện
        request.getRequestDispatcher("/edit-profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Chống lỗi font tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // 1. Lấy thông tin user hiện tại đang đăng nhập từ Session
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");

            if (currentUser != null) {
                // 2. Hứng dữ liệu mới từ form edit-profile.jsp gửi lên
                String fullname = request.getParameter("fullname");
                String email = request.getParameter("email");
                String password = request.getParameter("password"); // Pass mới (nếu có đổi)

                // 3. Cập nhật thông tin mới vào object
                currentUser.setFullname(fullname);
                currentUser.setEmail(email);
                currentUser.setPassword(password);

                // 4. Gọi DAO để update thẳng xuống Database (bằng JPA siêu mượt)
                UserDAO dao = new UserDAO();
                dao.update(currentUser); // Hàm merge() của JPA sẽ làm việc ở đây

                // 5. Cập nhật lại Session để thanh Menu hiển thị tên mới ngay lập tức
                session.setAttribute("currentUser", currentUser);

                // 6. Báo thành công
                request.setAttribute("message", "Cập nhật tài khoản thành công!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi cập nhật. Vui lòng thử lại!");
        }

        // Dù thành công hay thất bại cũng load lại trang đó để báo dòng chữ lên
        request.getRequestDispatcher("/edit-profile.jsp").forward(request, response);
    }
}