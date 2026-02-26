package Data.impl;

import Data.dao.VoucherDao;
import Data.driver.MySQLDriver;
import Model.Voucher;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VoucherImpl implements VoucherDao {
    Connection con = MySQLDriver.getConnection();
    public List<Voucher> findAll() {
        List<Voucher> list = new ArrayList<>();
        String sql = "SELECT * FROM vouchers ORDER BY id DESC"; // Mới nhất lên đầu
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new Voucher(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public void insert(Voucher v) {
        String sql = "INSERT INTO vouchers (code, discount_amount, quantity, expiry_date, status) VALUES (?, ?, ?, ?, ?)";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, v.getCode());
            sttm.setDouble(2, v.getDiscountAmount());
            sttm.setInt(3, v.getQuantity());
            sttm.setDate(4, v.getExpiryDate());
            sttm.setBoolean(5, v.isStatus());
            sttm.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public void update(Voucher v) {
        String sql = "UPDATE vouchers SET code=?, discount_amount=?, quantity=?, expiry_date=?, status=? WHERE id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, v.getCode());
            sttm.setDouble(2, v.getDiscountAmount());
            sttm.setInt(3, v.getQuantity());
            sttm.setDate(4, v.getExpiryDate());
            sttm.setBoolean(5, v.isStatus());
            sttm.setInt(6, v.getId());
            sttm.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public void delete(int id) {
        String sql = "DELETE FROM vouchers WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
            sttm.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public Voucher findByCode(String code) {
        String sql = "SELECT * FROM vouchers WHERE code = ? AND status = 1 AND quantity > 0 AND expiry_date >= CURDATE()";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, code);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) return new Voucher(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
    public List<Voucher> search(String keyword) {
    List<Voucher> list = new ArrayList<>();

    String sql = "SELECT * FROM vouchers WHERE code LIKE ?"; 
    try {
        PreparedStatement sttm = con.prepareStatement(sql);
        sttm.setString(1, "%" + keyword + "%");
        ResultSet rs = sttm.executeQuery();
        while (rs.next()) {
            list.add(new Voucher(rs));
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
    public List<Voucher> findAvailable() {
    List<Voucher> list = new ArrayList<>();
    String sql = "SELECT * FROM vouchers WHERE status = 1 AND quantity > 0 AND expiry_date >= CURDATE() ORDER BY discount_amount DESC";
    try {
        PreparedStatement sttm = con.prepareStatement(sql);
        ResultSet rs = sttm.executeQuery();
        while (rs.next()) {
            list.add(new Voucher(rs));
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
}