/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Data.impl;

import Data.dao.UserDao;
import Data.driver.MySQLDriver;
import java.util.logging.Logger;
import java.util.logging.Level;
import Model.User;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Admin
 */
public class UserImpl implements UserDao {

    Connection con = MySQLDriver.getConnection();

    public User findUser(String emailphone, String password) {
        String str;
        if (emailphone.contains("@")) {
            str = "select * from users where email = '" + emailphone + "' and password = '" + password + "'";
        } else {
            str = "select * from users where phone = '" + emailphone + "' and password = '" + password + "'";
        }
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (Exception ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    public User findUser(String emailphone) {
        String str;
        if (emailphone.contains("@")) {
            str = "select * from users where email = '" + emailphone + "'";
        } else {
            str = "select * from users where phone = '" + emailphone + "'";
        }
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (Exception ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

//    public void insertUser(String name, String email, String phone, String password) {
//        String str = "insert into users(name, email, phone, password,role)";
//        str += "values('" + name + "','" + email + "','" + phone + "','" + password + "','')";
//        try {
//            PreparedStatement sttm = con.prepareStatement(str);
//            sttm.execute();
//        } catch (SQLException ex) {
//            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
//        }
//    }

    public List<User> findAllUser() {
        List<User> listUser = new ArrayList<>();
        String str = "SELECT * FROM users";

        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String password = rs.getString("password");
                String role = rs.getString("role");

                String gender = rs.getString("gender");
                java.sql.Date birthday = rs.getDate("birthday");
                String avatar = rs.getString("avatar");
                java.sql.Timestamp createdAt = rs.getTimestamp("created_at");

                listUser.add(new User(id, name, email, phone, password, role, gender, birthday, avatar, createdAt));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }

        return listUser;
    }

    public void updateProfile(User user) {
 
        String sql = "UPDATE users SET name=?, phone=?, gender=?, birthday=? WHERE id=?";

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, user.getName());
            sttm.setString(2, user.getPhone());
            sttm.setString(3, user.getGender());
            sttm.setDate(4, user.getBirthday());
            sttm.setInt(5, user.getId());

            sttm.executeUpdate(); // Thực thi
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    public void insertUser(String name, String email, String phone, String password) {
        // Dùng ? để tránh lỗi SQL Injection và lỗi ký tự đặc biệt
        String sql = "INSERT INTO users(name, email, phone, password, role) VALUES(?, ?, ?, ?, ?)";
        
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, phone);
            sttm.setString(4, password);
            sttm.setString(5, ""); 
            
            sttm.executeUpdate();
            System.out.println("Insert User Success: " + email);
            
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    public void updateUser(User user) {
        String sql = "UPDATE users SET name=?, phone=?, gender=?, birthday=? WHERE id=?";
        
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, user.getName());
            sttm.setString(2, user.getPhone());
            sttm.setString(3, user.getGender());
            sttm.setDate(4, user.getBirthday()); 
            sttm.setInt(5, user.getId());
            
            sttm.executeUpdate();
           
            
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    public void deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
            sttm.executeUpdate();
            System.out.println("Đã xóa User ID: " + id);
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }
public List<User> searchUsers(String keyword) {
    List<User> list = new ArrayList<>();
    // Tìm kiếm theo tên OR email OR số điện thoại
    String sql = "SELECT * FROM users WHERE name LIKE ? OR email LIKE ? OR phone LIKE ?";
    
    try {
        Connection conn = MySQLDriver.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        // Thêm dấu % để tìm kiếm tương đối (chứa từ khóa)
        String searchPattern = "%" + keyword + "%";
        
        ps.setString(1, searchPattern);
        ps.setString(2, searchPattern);
        ps.setString(3, searchPattern);
        
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            // Sử dụng Constructor nhận ResultSet có sẵn trong Model User của bạn
            list.add(new User(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace(); // Nên log lỗi ra console để debug
    }
    return list;
}
}
