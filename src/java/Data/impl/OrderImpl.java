/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Data.impl;

import Data.dao.OrderDao;
import Data.driver.MySQLDriver;
import Model.Order;
import Model.OrderDetail;
import java.sql.*;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;


/**
 *
 * @author Admin
 */
public class OrderImpl implements OrderDao {
    Connection con = MySQLDriver.getConnection();
    public void insertOrder(Order order, List<OrderDetail> details) {
        String sqlOrder = "INSERT INTO orders (user_id, code, fullname, email, phone, address, note, total_money, status, order_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())";
        
        String sqlDetail = "INSERT INTO order_details (order_id, product_id, product_name, price, quantity, total) VALUES (?, ?, ?, ?, ?, ?)";

        try {
            if (con == null || con.isClosed()) {
                con = MySQLDriver.getConnection();
            }
            con.setAutoCommit(false); 

            PreparedStatement sttm = con.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            sttm.setInt(1, order.getUserId());
            sttm.setString(2, order.getCode()); 
            sttm.setString(3, order.getFullname());
            sttm.setString(4, order.getEmail());
            sttm.setString(5, order.getPhone());
            sttm.setString(6, order.getAddress());
            sttm.setString(7, order.getNote());
            sttm.setDouble(8, order.getTotalMoney());
            sttm.setInt(9, 1); 
            
            sttm.executeUpdate();

            ResultSet rs = sttm.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            PreparedStatement sttmDetail = con.prepareStatement(sqlDetail);
            for (OrderDetail detail : details) {
                sttmDetail.setInt(1, orderId);
                sttmDetail.setInt(2, detail.getProductId());
                sttmDetail.setString(3, detail.getProductName());
                sttmDetail.setDouble(4, detail.getPrice());
                sttmDetail.setInt(5, detail.getQuantity());
                sttmDetail.setDouble(6, detail.getPrice() * detail.getQuantity());
                sttmDetail.addBatch();
            }
            sttmDetail.executeBatch();

            con.commit();
        } catch (Exception e) {
            e.printStackTrace();
            try { if (con != null) con.rollback(); } catch (SQLException ex) {}
        } finally {
            try { if (con != null) con.setAutoCommit(true); } catch (SQLException ex) {}
        }
    }
    private List<OrderDetail> getDetailsByOrderId(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT * FROM order_details WHERE order_id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, orderId);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                OrderDetail d = new OrderDetail();
                d.setId(rs.getInt("id"));
                d.setOrderId(rs.getInt("order_id"));
                d.setProductId(rs.getInt("product_id"));
                d.setProductName(rs.getString("product_name")); 
                d.setPrice(rs.getDouble("price"));
                d.setQuantity(rs.getInt("quantity"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
   
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setCode(rs.getString("code"));
                o.setUserId(rs.getInt("user_id"));
                o.setFullname(rs.getString("fullname"));
                o.setEmail(rs.getString("email"));
                o.setPhone(rs.getString("phone"));
                o.setAddress(rs.getString("address"));
                o.setNote(rs.getString("note"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setStatus(rs.getInt("status"));
                o.setTotalMoney(rs.getDouble("total_money"));
                o.setDetails(getDetailsByOrderId(o.getId()));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, userId);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setCode(rs.getString("code"));
                o.setUserId(rs.getInt("user_id"));
                o.setFullname(rs.getString("fullname"));
                o.setTotalMoney(rs.getDouble("total_money"));
                o.setStatus(rs.getInt("status"));
               o.setOrderDate(rs.getTimestamp("order_date"));
                    
                o.setDetails(getDetailsByOrderId(o.getId())); 
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }


    public void updateStatus(int orderId, int status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, status);
            sttm.setInt(2, orderId);
            sttm.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
   public List<Order> getOrdersByStatus(int status) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE status = ? ORDER BY order_date DESC";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, status);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setCode(rs.getString("code"));
                o.setUserId(rs.getInt("user_id"));
                o.setFullname(rs.getString("fullname"));
                o.setEmail(rs.getString("email"));
                o.setPhone(rs.getString("phone"));
                o.setAddress(rs.getString("address"));
                o.setNote(rs.getString("note"));
                o.setOrderDate(rs.getTimestamp("order_date")); // Lưu ý dùng getTimestamp
                o.setStatus(rs.getInt("status"));
                o.setTotalMoney(rs.getDouble("total_money"));
                o.setDetails(getDetailsByOrderId(o.getId()));

                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}