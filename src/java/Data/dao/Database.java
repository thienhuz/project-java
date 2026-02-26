/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Data.dao;

import Data.impl.AddressImpl;
import Data.impl.CategoryImpl;
import Data.impl.OrderImpl;
import Data.impl.ProductImpl;
import Data.impl.UserImpl;
import Data.impl.VoucherImpl;
import java.sql.Connection;

/**
 *
 * @author lab
 */
public class Database {
    public static CategoryDao getCategoryDao(){
        return new CategoryImpl();
    }
    public static ProductDao getProductDao(){
        return new ProductImpl();
    }
    public static UserDao getUserDao(){
        return new UserImpl();
    }
public static VoucherDao getVoucherDao(){
    return new VoucherImpl();
}
public static AddressDao getAddressDao(){
        return new AddressImpl();
    }
    public static OrderDao getOrderDao(){
        return new OrderImpl();
    }
    
}
