package Model;
import java.sql.Date;
import java.util.List;
import java.sql.Timestamp;
public class Order {
    private int id;
    private String code; 
    private int userId;
    private String fullname;
    private String email;
    private String phone;
    private String address;
    private String note;
    private Timestamp orderDate;
    private int status;
    private double totalMoney;
    private List<OrderDetail> details;

    public List<OrderDetail> getDetails() {
        return details;
    }

    public void setDetails(List<OrderDetail> details) {
        this.details = details;
    }

    public Order() {}

    // Constructor có thêm tham số 'code'
    public Order(int userId, String code, String fullname, String email, String phone, String address, String note, double totalMoney) {
        this.userId = userId;
        this.code = code; // <--- Gán giá trị
        this.fullname = fullname;
        this.email = email;
        this.phone = phone;
        this.address = address;
        this.note = note;
        this.totalMoney = totalMoney;
        this.status = 1; 
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getCode() { return code; } // <--- Getter mới
    public void setCode(String code) { this.code = code; } // <--- Setter mới
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }
   public Timestamp getOrderDate() { 
        return orderDate; 
    }

    public void setOrderDate(Timestamp orderDate) { 
        this.orderDate = orderDate; 
    }
    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
    public double getTotalMoney() { return totalMoney; }
    public void setTotalMoney(double totalMoney) { this.totalMoney = totalMoney; }
}