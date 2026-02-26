package Data.impl;

import Data.dao.AddressDao;
import Data.driver.MySQLDriver; // Import file Driver của bạn
import Model.UserAddress;
import java.sql.*;

public class AddressImpl implements AddressDao { // Phải là class implements interface

    @Override
    public UserAddress getAddressByUserId(int userId) {
        String sql = "SELECT * FROM user_addresses WHERE user_id = ?";

        try (Connection conn = MySQLDriver.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new UserAddress(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getString("address_detail"),
                    rs.getString("city")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public void saveOrUpdate(int userId, String detail, String city) {
        UserAddress current = getAddressByUserId(userId);
        String sql;
        
        if (current == null) {
            sql = "INSERT INTO user_addresses (address_detail, city, user_id) VALUES (?, ?, ?)";
        } else {
            sql = "UPDATE user_addresses SET address_detail = ?, city = ? WHERE user_id = ?";
        }
        
        try (Connection conn = MySQLDriver.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, detail);
            ps.setString(2, city);
            ps.setInt(3, userId);
            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}