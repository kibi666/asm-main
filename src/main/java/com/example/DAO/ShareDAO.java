package com.example.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.example.Model.Share;
import com.example.Util.DBConnector;

public class ShareDAO {
    // Hàm lưu lịch sử chia sẻ video
    public boolean insert(Share share) {
        // Cột Id tự tăng và ShareDate lấy mặc định nên bỏ qua trong câu lệnh INSERT
        String sql = "INSERT INTO Shares (UserId, VideoId, Emails) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, share.getUserId());
            ps.setString(2, share.getVideoId());
            ps.setString(3, share.getEmails());
            
            return ps.executeUpdate() > 0; // Trả về true nếu insert thành công
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}