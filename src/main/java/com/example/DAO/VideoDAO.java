package com.example.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.example.Model.Video;
import com.example.Util.DBConnector;

public class VideoDAO {

    // 1. Cấu hình chuỗi kết nối CSDL SQL Server
    private final String URL = "jdbc:sqlserver://localhost:1433;databaseName=ASM_JAVA;encrypt=false";
    private final String USER = "sa"; 
    private final String PASS = "12345"; 

    // Hàm hỗ trợ mở kết nối
    private Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(URL, USER, PASS);
    }

    // Lấy danh sách Video phân trang, sắp xếp giảm dần theo lượt xem
    public List<Video> findAllOrderByViewsDesc(int currentPage, int pageSize) {
        List<Video> list = new ArrayList<>();
        // Công thức tính OFFSET: (Trang hiện tại - 1) * Số phần tử 1 trang
        int offset = (currentPage - 1) * pageSize; 
        
        String sql = "SELECT * FROM Videos ORDER BY Views DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Video video = new Video();
                    video.setId(rs.getString("Id"));
                    video.setTitle(rs.getString("Title"));
                    video.setPoster(rs.getString("Poster"));
                    video.setViews(rs.getInt("Views"));
                    video.setDescription(rs.getString("Description"));
                    video.setActive(rs.getBoolean("Active"));
                    list.add(video);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Đếm tổng số lượng video đang có để tính số trang
    public int getTotalVideoCount() {
        String sql = "SELECT COUNT(*) FROM Videos";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Thêm mới một Video
    public boolean insert(Video video) {
        String sql = "INSERT INTO Videos (Id, Title, Poster, Views, Description, Active) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, video.getId());
            ps.setString(2, video.getTitle());
            ps.setString(3, video.getPoster());
            ps.setInt(4, video.getViews());
            ps.setString(5, video.getDescription());
            ps.setBoolean(6, video.isActive());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật thông tin Video
    public boolean update(Video video) {
        String sql = "UPDATE Videos SET Title = ?, Poster = ?, Views = ?, Description = ?, Active = ? WHERE Id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, video.getTitle());
            ps.setString(2, video.getPoster());
            ps.setInt(3, video.getViews());
            ps.setString(4, video.getDescription());
            ps.setBoolean(5, video.isActive());
            ps.setString(6, video.getId()); // Điều kiện WHERE
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa Video theo ID
    public boolean delete(String id) {
        String sql = "DELETE FROM Videos WHERE Id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Lấy thông tin 1 Video bằng ID (Dùng khi click vào Poster để xem chi tiết hoặc khi Admin muốn Edit)
    public Video findById(String id) {
        String sql = "SELECT * FROM Videos WHERE Id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Video video = new Video();
                    video.setId(rs.getString("Id"));
                    video.setTitle(rs.getString("Title"));
                    video.setPoster(rs.getString("Poster"));
                    video.setViews(rs.getInt("Views"));
                    video.setDescription(rs.getString("Description"));
                    video.setActive(rs.getBoolean("Active"));
                    return video;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // Trả về null nếu không tìm thấy
    }
}
