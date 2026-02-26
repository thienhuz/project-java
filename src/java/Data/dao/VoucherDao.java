/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package Data.dao;

import Model.Voucher;
import java.util.List;

/**
 *
 * @author Admin
 */
public interface VoucherDao {
    public Voucher findByCode(String code);
    public List<Voucher> findAll();
    public void insert(Voucher v);
    public void update(Voucher v);
    public void delete(int id);
    public List<Voucher> findAvailable();
}
