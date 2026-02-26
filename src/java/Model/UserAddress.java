package Model;

public class UserAddress {
    private int id;
    private int userId;
    private String addressDetail; // Khớp với DB: address_detail
    private String city;          // Khớp với DB: city

    public UserAddress() {}

    public UserAddress(int id, int userId, String addressDetail, String city) {
        this.id = id;
        this.userId = userId;
        this.addressDetail = addressDetail;
        this.city = city;
    }

    // Các Getter và Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getAddressDetail() { return addressDetail; }
    public void setAddressDetail(String addressDetail) { this.addressDetail = addressDetail; }
    
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
}