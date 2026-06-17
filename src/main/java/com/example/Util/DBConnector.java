package com.example.Util; // Khai báo đúng tên package chứa file này

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnector {
    // Chuyển toàn bộ cấu hình kết nối từ DAO sang đây
    private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=ASM_JAVA;encrypt=false";
    private static final String USER = "sa"; 
    private static final String PASS = "222007"; 

    // Hàm dùng chung (static) để lấy Connection
    public static Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}