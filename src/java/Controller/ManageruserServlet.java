/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Data.dao.Database;
import Data.dao.UserDao;
import Model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Date;
import java.util.List;

/**
 *
 * @author Admin
 */
@WebServlet(name = "ManageruserServlet", urlPatterns = {"/manager-users"})
public class ManageruserServlet extends HttpServlet {

    // Regex để kiểm tra dữ liệu
    private static final String EMAIL_REGEX = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
    private static final String PHONE_REGEX = "^\\d{10}$";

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
            out.println("<title>Servlet ManageruserServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ManageruserServlet at " + request.getContextPath() + "</h1>");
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
    
    request.setCharacterEncoding("UTF-8");
    
    // Lấy từ khóa tìm kiếm từ URL (ví dụ: ?search=abc)
    String keyword = request.getParameter("search");
    
    UserDao userDao = Database.getUserDao();
    List<User> listUser;

    // Logic: Nếu có từ khóa -> Tìm kiếm, Ngược lại -> Lấy tất cả
    if (keyword != null && !keyword.trim().isEmpty()) {
        listUser = userDao.searchUsers(keyword.trim());
    } else {
        listUser = userDao.findAllUser();
    }
    
    // Lưu danh sách và từ khóa vào request để giữ lại giá trị trên thanh tìm kiếm
    request.setAttribute("listUser", listUser);
    request.setAttribute("searchKeyword", keyword); // Để hiển thị lại trong input

    request.getRequestDispatcher("./Views/Manageruser.jsp").forward(request, response);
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
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        
        try {
           
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            
            UserDao userDao = Database.getUserDao();

            if ("add".equals(action)) {          
                String email = request.getParameter("email");
                String password = request.getParameter("password");
               
                if (!email.matches(EMAIL_REGEX) || !phone.matches(PHONE_REGEX)) {
                    response.sendRedirect("manager-users?error=invalid_format");
                    return;
                }
             
                String encodedPassword = getMd5(password);
              
                userDao.insertUser(name, email, phone, encodedPassword);
                
            } else if ("edit".equals(action)) {
                // --- XỬ LÝ SỬA USER ---
                int id = Integer.parseInt(request.getParameter("id")); // Lấy ID từ input hidden
                String gender = request.getParameter("gender");
                String birthdayStr = request.getParameter("birthday"); // yyyy-MM-dd
                
                // Kiểm tra Regex Phone
                if (!phone.matches(PHONE_REGEX)) {
                    response.sendRedirect("manager-users?error=invalid_phone");
                    return;
                }
                
                // Xử lý ngày sinh (String -> Date)
                Date birthday = null;
                if(birthdayStr != null && !birthdayStr.isEmpty()){
                    birthday = Date.valueOf(birthdayStr);
                }
                
                // Tạo đối tượng User để update
                // (Lưu ý: Bạn cần đảm bảo Model User có constructor này hoặc dùng setter)
                User userToUpdate = new User();
                userToUpdate.setId(id);
                userToUpdate.setName(name);
                userToUpdate.setPhone(phone);
                userToUpdate.setGender(gender);
                userToUpdate.setBirthday(birthday);
                
                // Gọi hàm update
                userDao.updateUser(userToUpdate);
            }
            
            // Quay lại trang quản lý
            response.sendRedirect("manager-users");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manager-users?error=system_error");
        }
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

    // Hàm hỗ trợ mã hóa MD5
    public String getMd5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] messageDigest = md.digest(input.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : messageDigest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }
}