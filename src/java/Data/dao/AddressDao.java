package Data.dao;

import Model.UserAddress;

public interface AddressDao {
    UserAddress getAddressByUserId(int userId);
    void saveOrUpdate(int userId, String detail, String city);
}