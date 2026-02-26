/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Data.impl;

import Data.dao.ProductDao;
import Data.driver.MySQLDriver;
import Model.Category;
import Model.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author VICTUS
 */
public class ProductImpl implements ProductDao {
    Connection con = MySQLDriver.getConnection();
    public List<Product> findAllProduct() {
        List<Product> listProduct = new ArrayList<>();
        String str = "select * from products";
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                int id_category = rs.getInt("id_category");
                int quantity = rs.getInt("quantity");
                String image = rs.getString("image");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                String description = rs.getString("description");
                listProduct.add(new Product(id, id_category, quantity, image, name, price, status, description));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }

    public Product findProduct(int id_product) {
        String sql = "select * from  products where id =" + id_product;
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Product(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    public void insertProduct(Product product) {
        String sql = "INSERT INTO products (name, image, price, quantity, description, id_category, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, product.getName());
            sttm.setString(2, product.getImage());
            sttm.setDouble(3, product.getPrice());
            sttm.setInt(4, product.getQuantity());
            sttm.setString(5, product.getDescription());
            sttm.setInt(6, product.getId_category());
            sttm.setBoolean(7, product.isStatus()); 
            sttm.executeUpdate(); 
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    public void updateProduct(Product p) {
        String sql = "UPDATE products SET name=?, image=?, price=?, quantity=?, description=?, id_category=? WHERE id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, p.getName());
            sttm.setString(2, p.getImage());
            sttm.setDouble(3, p.getPrice());
            sttm.setInt(4, p.getQuantity());
            sttm.setString(5, p.getDescription());
            sttm.setInt(6, p.getId_category());
            sttm.setInt(7, p.getId()); 

            sttm.executeUpdate();

        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public void deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
           sttm.executeUpdate();


        } catch (SQLException ex) {
            System.err.println("Lỗi Xóa Sản Phẩm: " + ex.getMessage());
        
            ex.printStackTrace();
        }
    }
    public List<Product> searchProductByName(String keyword) {
        List<Product> list = new ArrayList<>();
        
        String sql = "SELECT * FROM products WHERE name LIKE ? OR description LIKE ?";
        
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            String search = "%" + keyword + "%";
  
            sttm.setString(1, search);
            sttm.setString(2, search);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public List<Product> searchProductSmart(String keyword, double maxPrice) {
        List<Product> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE 1=1 ");
        
    
        if (keyword != null && !keyword.isEmpty()) {
            sql.append("AND (name LIKE ? OR description LIKE ?) ");
        }
        
        if (maxPrice > 0) {
            sql.append("AND price <= ? ");
        }
        
        try {
            PreparedStatement sttm = con.prepareStatement(sql.toString());
            int index = 1;
            
            if (keyword != null && !keyword.isEmpty()) {
                String search = "%" + keyword + "%";
                sttm.setString(index++, search);
                sttm.setString(index++, search);
            }
            
            if (maxPrice > 0) {
                sttm.setDouble(index, maxPrice);
            }
            
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
