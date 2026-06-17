package com.example.DAO;

import java.util.List;

import javax.persistence.EntityManager; // Đảm bảo tên file này khớp với Utils bro đã tạo
import javax.persistence.TypedQuery;

import com.example.Model.User;
import com.example.Util.JPAUtils;

public class UserDAO {

    // 1. Hàm THÊM (CREATE)
    public void insert(User user) throws Exception {
        EntityManager em = JPAUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(user); // JPA tự sinh câu lệnh INSERT
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // 2. Hàm SỬA (UPDATE) - Dùng em.merge()
    public void update(User user) throws Exception {
        EntityManager em = JPAUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(user); // [GIẢI THÍCH]: Lệnh merge = UPDATE. Nhét nguyên object vào là nó tự cập nhật!
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // 3. Hàm XÓA (DELETE)
    public void delete(String id) throws Exception {
        EntityManager em = JPAUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            User user = em.find(User.class, id); 
            if (user != null) {
                em.remove(user); // JPA tự sinh câu lệnh DELETE
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // 4. Hàm TÌM 1 USER (READ) - Chỉ mất đúng 1 dòng lệnh!
    public User findById(String id) {
        EntityManager em = JPAUtils.getEntityManager();
        try {
            // [GIẢI THÍCH]: Lệnh find = SELECT * FROM Users WHERE Id = ?
            return em.find(User.class, id); 
        } finally {
            em.close();
        }
    }

    // 5. Hàm LẤY TẤT CẢ (READ ALL) - Không cần vòng lặp while(rs.next()) cực khổ nữa
    public List<User> findAll() {
        EntityManager em = JPAUtils.getEntityManager();
        try {
            // [GIẢI THÍCH]: JPQL lấy nguyên cả bảng và tự động ép kiểu thành List<User>
            String jpql = "SELECT u FROM User u";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            return query.getResultList(); 
        } finally {
            em.close();
        }
    }

    // 6. Hàm KIỂM TRA ĐĂNG NHẬP (Lấy theo 2 điều kiện)
    public User checkLogin(String id, String password) {
        EntityManager em = JPAUtils.getEntityManager();
        String jpql = "SELECT u FROM User u WHERE u.id = :uid AND u.password = :upass";
        try {
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("uid", id);      
            query.setParameter("upass", password);
            return query.getSingleResult(); // Trả về đúng 1 người
        } catch (Exception e) {
            return null; // Không tìm thấy hoặc sai pass thì trả về null
        } finally {
            em.close();
        }
    }
}