/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package Data.dao;

import Model.User;
import java.util.List;

/**
 *
 * @author Admin
 */
public interface UserDao {
    public User findUser(String emailphone, String password);
    public User findUser(String emailphone);
    public void insertUser(String name, String email, String phone, String password);
    public List<User> findAllUser();
    public void updateProfile(User user);
    public void updateUser(User user);
    public void deleteUser(int id);
    public List<User> searchUsers(String keyword);
}
