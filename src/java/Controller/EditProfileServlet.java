package Controller;

import Data.dao.Database;
import Model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Date;

@WebServlet(name = "EditProfileServlet", urlPatterns = {"/edit-profile"})
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Model.User user = (Model.User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        // Lấy địa chỉ hiện tại để điền vào ô input
        Data.dao.AddressDao addressDao = Data.dao.Database.getAddressDao();
        Model.UserAddress addr = addressDao.getAddressByUserId(user.getId());
        request.setAttribute("userAddress", addr);

        request.getRequestDispatcher("./Views/EditProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); 
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        String dobStr = request.getParameter("birthday"); 
String addressDetail = request.getParameter("addressDetail");
        String city = request.getParameter("city");
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        Date birthday = null;
        if (dobStr != null && !dobStr.isEmpty()) {
            birthday = Date.valueOf(dobStr);
        }
        User updatedUser = new User(
                currentUser.getId(),
                name,
                currentUser.getEmail(), 
                phone,
                currentUser.getPassword(),
                currentUser.getRole(),
                gender,
                birthday,
                currentUser.getAvatar(),
                currentUser.getCreatedAt()
        );
        Database.getUserDao().updateProfile(updatedUser);

        session.setAttribute("user", updatedUser);
        Data.dao.AddressDao addressDao = Data.dao.Database.getAddressDao();
        addressDao.saveOrUpdate(currentUser.getId(), addressDetail, city);
        response.sendRedirect("profile");
    }
}