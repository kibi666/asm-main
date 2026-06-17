package com.example.DAO;

import com.example.Model.Favorite;
import com.example.Util.DBConnector;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class FavoriteDAO {
    // Hàm thêm một lượt thích (Like) vào CSDL
    public boolean insert(Favorite fav) {
        // Cột Id tự tăng (IDENTITY) và LikeDate lấy mặc định (GETDATE) nên chỉ cần insert UserId và VideoId
        String sql = "INSERT INTO Favorites (UserId, VideoId) VALUES (?, ?)";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, fav.getUserId());
            ps.setString(2, fav.getVideoId());
            
            return ps.executeUpdate() > 0; // Trả về true nếu insert thành công
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}