/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Data.dao.Database;
import Model.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 *
 * @author HP
 */
@WebServlet(name = "ChatbotServlet", urlPatterns = {"/api-chatbot"})
public class ChatbotServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ChatbotServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ChatbotServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
   protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String rawMessage = request.getParameter("message");
        String botReply = "";
        List<Product> products = new ArrayList<>();
        
        if (rawMessage != null && !rawMessage.trim().isEmpty()) {
            String msg = rawMessage.toLowerCase().trim();

           
            if (isGreeting(msg)) {
                botReply = "Chào bạn! Mình là trợ lý AI siêu cấp vip pro. Bạn cần tìm đồ gia dụng gì? (Ví dụ: 'Tìm nồi cơm dưới 1 triệu'...)";
            } else if (msg.contains("cảm ơn") || msg.contains("thanks")) {
                botReply = "Rất vui được giúp bạn! Cần gì cứ gọi mình nhé.";
            } else if (msg.contains("địa chỉ") || msg.contains("ở đâu")) {
                botReply = "Shop ở 123 Phố Gia Dụng, Hà Nội bạn nhé!";
            } else {
                double maxPrice = extractPrice(msg);
                
                // B. Lọc từ khóa chính (Bỏ từ thừa: "tôi muốn", "tìm giúp"...)
                String keyword = extractKeywords(msg);
                
                // C. Xử lý từ đồng nghĩa (Ví dụ: "chén" -> "bát")
                keyword = mapSynonyms(keyword);

                // D. Gọi Database tìm kiếm
                products = Database.getProductDao().searchProductSmart(keyword, maxPrice);
                
                if (products.isEmpty()) {
                    botReply = "Hic, mình đã cố gắng tìm '" + keyword + "' " 
                             + (maxPrice > 0 ? "giá dưới " + (int)maxPrice + "k" : "") 
                             + " nhưng không thấy. Bạn thử tìm món khác xem?";
                } else {
                    botReply = "Okela! Mình tìm thấy " + products.size() + " sản phẩm hợp với ý bạn:";
                }
            }
        } else {
            botReply = "Bạn chưa nhập gì cả!";
        }

        // --- 3. XUẤT JSON ---
        out.print(buildJson(botReply, products));
        out.flush();
    }

    // --- CÁC HÀM HỖ TRỢ "THÔNG MINH" ---

    // Kiểm tra câu chào
    private boolean isGreeting(String msg) {
        return msg.contains("chào") || msg.equals("hi") || msg.contains("hello") || msg.contains("bạn ơi");
    }

    // Hàm lọc từ khóa: Loại bỏ các từ đệm vô nghĩa để lấy danh từ chính
    private String extractKeywords(String msg) {
        // Danh sách từ thừa cần loại bỏ
        String[] stopWords = {
            "tôi muốn", "muốn mua", "tìm giúp", "tìm kiếm", "cho tôi", "mình cần", 
            "có bán", "sản phẩm", "cái", "chiếc", "loại", "nào", "để", "làm", "giúp", "với", "không"
        };
        
        for (String word : stopWords) {
            msg = msg.replace(word, "");
        }
        
        // Loại bỏ luôn các cụm từ chỉ giá tiền để tránh tìm kiếm nhầm vào tên
        msg = msg.replaceAll("dưới \\d+k", "")
                 .replaceAll("dưới \\d+ triệu", "")
                 .replaceAll("khoảng \\d+k", "");
                 
        return msg.trim();
    }

    // Hàm hiểu từ đồng nghĩa (Dictionary)
    private String mapSynonyms(String keyword) {
        if (keyword.contains("chén")) return "bát";
        if (keyword.contains("ly")) return "cốc";
        if (keyword.contains("nấu ăn") || keyword.contains("nấu nướng")) return "nồi chảo";
        if (keyword.contains("dọn nhà") || keyword.contains("vệ sinh")) return "hút bụi";
        if (keyword.contains("xay sinh tố")) return "máy xay";
        if (keyword.contains("lạnh") || keyword.contains("mát")) return "quạt";
        return keyword;
    }

    // Hàm tách giá tiền từ câu nói (Ví dụ: "dưới 500k" -> 500000)
    private double extractPrice(String msg) {
        double price = 0;
        // Bắt pattern: số + k (ví dụ: 500k, 200k)
        Pattern pK = Pattern.compile("dưới (\\d+)k");
        Matcher mK = pK.matcher(msg);
        if (mK.find()) {
            price = Double.parseDouble(mK.group(1)) * 1000; // Nhân 1000
        }
        
        // Bắt pattern: số + triệu (ví dụ: 1 triệu, 2 triệu)
        Pattern pM = Pattern.compile("dưới (\\d+) triệu");
        Matcher mM = pM.matcher(msg);
        if (mM.find()) {
            price = Double.parseDouble(mM.group(1)) * 1000000; // Nhân 1 triệu
        }
        
        return price;
    }

    // Hàm tạo JSON string
    private String buildJson(String reply, List<Product> products) {
        StringBuilder json = new StringBuilder();
        json.append("{");
        json.append("\"reply\": \"").append(reply).append("\",");
        json.append("\"products\": [");
        
        int limit = Math.min(products.size(), 5);
        for (int i = 0; i < limit; i++) {
            Product p = products.get(i);
            json.append("{");
            json.append("\"id\":").append(p.getId()).append(",");
            String safeName = p.getName().replace("\"", "\\\""); 
            json.append("\"name\":\"").append(safeName).append("\",");
            json.append("\"price\":").append(p.getPrice()).append(",");
            json.append("\"image\":\"").append(p.getImage()).append("\"");
            json.append("}");
            if (i < limit - 1) json.append(",");
        }
        json.append("]");
        json.append("}");
        return json.toString();
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
