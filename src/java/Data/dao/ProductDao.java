/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package Data.dao;

import Model.Product;
import java.util.List;

/**
 *
 * @author Admin
 */
public interface ProductDao {
    public List<Product> findAllProduct();
    public Product findProduct(int id_product);
    public void insertProduct(Product product);
    public void updateProduct(Product product);
    public void deleteProduct(int id);
    public List<Product> searchProductByName(String keyword);
    public List<Product> searchProductSmart(String keyword, double maxPrice);
}
