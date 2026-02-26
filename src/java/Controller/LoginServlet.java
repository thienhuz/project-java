/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Data.dao.Database;
import Data.utils.API;
import Model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author VICTUS
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    /**
     * Handles the HTTP <code>GET</code> method.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("title", "Login Page...");
        // Đảm bảo loại bỏ các lỗi cũ trước khi hiển thị lại trang
        if (request.getSession().getAttribute("showSignUpMode") == null) {
            request.getSession().removeAttribute("err_email");
            request.getSession().removeAttribute("err_phone");
            request.getSession().removeAttribute("err_repassword");
            request.getSession().removeAttribute("user_exist");
        }
        
        request.getRequestDispatcher("./Views/Login.jsp").include(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy tham số 'name'. Nếu có, đó là request ĐĂNG KÝ.
        String name = request.getParameter("name");
        
        if (name != null && !name.trim().isEmpty()) {
        
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String password = request.getParameter("password");
            String repassword = request.getParameter("repassword");
            
            String Email_Regex = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
            String Phone_Regex="^\\d{10}$";
            boolean err = false;

            if(!email.matches(Email_Regex)){
                request.getSession().setAttribute("err_email", "*Email is incorrect");
                err = true;
            }else{
                request.getSession().removeAttribute("err_email");
            }
            if(!phone.matches(Phone_Regex)){
                request.getSession().setAttribute("err_phone", "*Phone has 10 digits");
                err = true;
            }else{
                request.getSession().removeAttribute("err_phone");
            }
            // SỬA: Dùng equals() để so sánh mật khẩu
            if(!password.equals(repassword)){
                request.getSession().setAttribute("err_repassword", "*Password not match!");
                err = true;
            }else{
                request.getSession().removeAttribute("err_repassword");
            }
            
            // Nếu có lỗi nhập liệu
            if(err){
                request.getSession().setAttribute("showSignUpMode", "true"); 
                response.sendRedirect("login"); 
                return; 
            }else{
                // Kiểm tra người dùng đã tồn tại
                if(Database.getUserDao().findUser(email) != null || Database.getUserDao().findUser(phone) != null){
                    request.getSession().setAttribute("user_exist", "*User has existed") ;
                    request.getSession().setAttribute("showSignUpMode", "true"); 
                    response.sendRedirect("login"); 
                    return; 
                }else{
                    // Chèn người dùng mới vào database (Mã hóa mật khẩu bằng MD5)
                    Database.getUserDao().insertUser(name, email, phone, API.getMd5(password));
                    
                    User user = Database.getUserDao().findUser(email);
                    request.getSession().setAttribute("user", user);
                    request.getSession().removeAttribute("user_exist");
                    request.getSession().removeAttribute("showSignUpMode");
                    
                    // Xử lý tên ngắn
                    String fullName = user.getName();
                    String[] parts = fullName.trim().split(" ");
                    String shortName = parts[parts.length - 1];
                    request.getSession().setAttribute("shortName", shortName);
                    
                    response.sendRedirect("home");
                    return; 
                }
            }
            
        } else {

            
            String emailphone = request.getParameter("emailphone");
            String password = request.getParameter("password");
            
            // Mã hóa mật khẩu đầu vào bằng MD5 trước khi tìm kiếm
            String md5Password = API.getMd5(password);
            
            // Tìm người dùng với mật khẩu đã mã hóa
            User user = Database.getUserDao().findUser(emailphone, md5Password);

            if(user == null)
            {
                request.getSession().setAttribute("error_login", "Email/Phone or PassWord is incorred!");
                response.sendRedirect("login");
            }
            else
            {
                // Đăng nhập thành công
                request.getSession().removeAttribute("error_login");
                request.getSession().removeAttribute("showSignUpMode"); 
                if(user.getRole().equals("admin"))
            {
                request.getSession().setAttribute("user", user);
                String fullName = user.getName();
                String[] parts = fullName.trim().split(" ");
                String shortName = parts[parts.length - 1]; 
                request.getSession().setAttribute("shortName", shortName);
                 response.sendRedirect("admin");
            }
                // Thiết lập session và chuyển hướng về trang HOME cho cả Admin và User
                else
                {
                    request.getSession().setAttribute("user", user);
                String fullName = user.getName();
                String[] parts = fullName.trim().split(" ");
                String shortName = parts[parts.length - 1]; 
                request.getSession().setAttribute("shortName", shortName);
                
                // SỬA ĐỔI: Chuyển hướng ADMIN (hoặc bất kỳ user nào) về HOME
                response.sendRedirect("home");
                }
                
            }
            return; 
        }
    }

    /**
     * Returns a short description of the servlet.
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}