package Model;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.Timestamp;

public class User {
    private int id;
    private String name, email, phone, password, role;
    private String gender;
    private Date birthday;
    private String avatar;
    private Timestamp createdAt;

    // 1. Constructor rỗng (BẮT BUỘC PHẢI CÓ)
    public User() {
    }

    // 2. Constructor đầy đủ
    public User(int id, String name, String email, String phone, String password, String role, 
                String gender, Date birthday, String avatar, Timestamp createdAt) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.role = role;
        this.gender = gender;
        this.birthday = birthday;
        this.avatar = avatar;
        this.createdAt = createdAt;
    }

    // 3. Constructor từ ResultSet
    public User(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.name = rs.getString("name");
        this.email = rs.getString("email");
        this.phone = rs.getString("phone");
        this.password = rs.getString("password");
        this.role = rs.getString("role");
        this.gender = rs.getString("gender");
        this.birthday = rs.getDate("birthday");
        this.avatar = rs.getString("avatar");
        this.createdAt = rs.getTimestamp("created_at");
    }

    // --- CÁC HÀM GETTER VÀ SETTER (BẮT BUỘC) ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public Date getBirthday() { return birthday; }
    public void setBirthday(Date birthday) { this.birthday = birthday; }

    public String getAvatar() { return avatar; }
    public void setAvatar(String avatar) { this.avatar = avatar; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}