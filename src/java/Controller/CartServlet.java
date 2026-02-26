/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Data.dao.Database;
import Model.Product;
import Model.User;
import Model.UserAddress;
import Model.Voucher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/**
 *
 * @author Admin
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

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
            out.println("<title>Servlet CartServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CartServlet at " + request.getContextPath() + "</h1>");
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
       
       HttpSession session = request.getSession();
        User user = (Model.User) session.getAttribute("user");

      
        if (user != null) {
            
            Data.dao.AddressDao addressDao = Data.dao.Database.getAddressDao();
            UserAddress addr = addressDao.getAddressByUserId(user.getId());
            request.setAttribute("userAddress", addr);
        }
        if(request.getParameter("clear")!=null)request.getSession().setAttribute("cart", new ArrayList<>());
        request.setAttribute("title", "Cart Page...");
        List<Voucher> listVouchers = Database.getVoucherDao().findAvailable();
    request.setAttribute("listVouchers", listVouchers);
        request.getRequestDispatcher("./Views/Cart.jsp").include(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        String action = request.getParameter("action");
        int id_product = Integer.parseInt(request.getParameter("id_product"));
        switch (action) {
            case "update":
                doUpdate(request, id_product);
                break;
            case "delete":
                doDelete(request, id_product);
                break;
        }
      
        response.sendRedirect("cart"); 
    }
    
    void doUpdate(HttpServletRequest request, int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        String quantityRaw = request.getParameter("quantity");
        
        if(cart != null && quantityRaw != null) {
            int quantity = Integer.parseInt(quantityRaw);
     
            if (quantity <= 0) {
                doDelete(request, id_product);
                return;
            }
            for(Product pro: cart){
                if(pro.getId() == id_product){
                    pro.setQuantity(quantity);
                    break;
                }
            }
        }
        request.getSession().setAttribute("cart", cart);
    }
    
  
    void doDelete(HttpServletRequest request, int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        
        if(cart != null) {
            Iterator<Product> iterator = cart.iterator();
            while(iterator.hasNext()){
                Product pro = iterator.next();
                if(pro.getId() == id_product){
                    iterator.remove();
                    break;
                }
            }
        }
        
        request.getSession().setAttribute("cart", cart);
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }
 

}
