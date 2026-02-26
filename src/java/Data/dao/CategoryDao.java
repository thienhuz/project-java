/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package Data.dao;

import Model.Category;
import java.util.List;

/**
 *
 * @author Admin
 */
public interface CategoryDao {
    public List<Category> findAllCategory();
    public void insertCategory(String name);
    public void deleteCategory(int id);
    public void updateCategory(int id, String name, String newName);
}
