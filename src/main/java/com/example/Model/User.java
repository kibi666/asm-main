package com.example.Model;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity //Biến Class này thành 1 Thực thể kết nối DB
@Table(name = "Users") // Chỉ định đúng tên bảng trong SQL
public class User {
    
    @Id // Báo cho Java biết biến 'id' này là Khóa Chính (Primary Key)
    private String id;
    private String password;
    private String email;
    private String fullname;
    private boolean admin;
    public User() {}

    public User(String id, String password, String email, String fullname, boolean admin) {
        this.id = id;
        this.password = password;
        this.email = email;
        this.fullname = fullname;
        this.admin = admin;
    }
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFullname() {
        return fullname;
    }

    public void setFullname(String fullname) {
        this.fullname = fullname;
    }

    public boolean isAdmin() {
        return admin;
    }

    public void setAdmin(boolean admin) {
        this.admin = admin;
    }
}
