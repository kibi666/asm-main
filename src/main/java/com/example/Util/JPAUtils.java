package com.example.Util;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

public class JPAUtils {
    // Gọi đúng cái tên "PolyOE" trong file XML ở trên
    private static EntityManagerFactory factory = Persistence.createEntityManagerFactory("PolyOE");

    // [GIẢI THÍCH]: Hàm này trả về 1 ông EntityManager. Ông này là trùm, 
    // thay thế cho toàn bộ Connection, PreparedStatement, ResultSet ngày xưa.
    public static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }
}