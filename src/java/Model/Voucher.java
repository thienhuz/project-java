package Model;

import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Voucher {
    private int id;
    private String code;
    private double discountAmount;
    private int quantity;
    private Date expiryDate;
    private boolean status;

    public Voucher() { }

    public Voucher(int id, String code, double discountAmount, int quantity, Date expiryDate, boolean status) {
        this.id = id;
        this.code = code;
        this.discountAmount = discountAmount;
        this.quantity = quantity;
        this.expiryDate = expiryDate;
        this.status = status;
    }

    public Voucher(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.code = rs.getString("code");
        this.discountAmount = rs.getDouble("discount_amount");
        this.quantity = rs.getInt("quantity");
        this.expiryDate = rs.getDate("expiry_date");
        this.status = rs.getBoolean("status");
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public double getDiscountAmount() { return discountAmount; }
    public void setDiscountAmount(double discountAmount) { this.discountAmount = discountAmount; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public Date getExpiryDate() { return expiryDate; }
    public void setExpiryDate(Date expiryDate) { this.expiryDate = expiryDate; }
    public boolean isStatus() { return status; }
    public void setStatus(boolean status) { this.status = status; }
}