/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Data.dao.Database;
import Model.Category;
import Model.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author VICTUS
 */
@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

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
            out.println("<title>Servlet HomeServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet HomeServlet at " + request.getContextPath() + "</h1>");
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
        
        HttpSession session = request.getSession(); // Lấy session

        List<Category> listCategory = Database.getCategoryDao().findAllCategory();
        request.setAttribute("listCategory", listCategory);
     
        String keyword = request.getParameter("keyword");
        String idCategoryParam = request.getParameter("id_category");
        String idProductParam = request.getParameter("id_product"); // Lấy ID sản phẩm
        
        if(idCategoryParam != null && !idCategoryParam.isEmpty()) {
            try {
                request.setAttribute("id_category", Integer.parseInt(idCategoryParam));
            } catch(NumberFormatException e) {}
        }

        if (idProductParam != null && !idProductParam.isEmpty()) {
            try {
                int id_product = Integer.parseInt(idProductParam);
              
                Product newProduct = Database.getProductDao().findProduct(id_product); 
                
                if (newProduct != null) {
                    List<Product> cart = (List<Product>) session.getAttribute("cart");
                    if (cart == null) {
                        cart = new ArrayList<>();
                    }

                    boolean found = false;
                    for (Product p : cart) {
                        if (p.getId() == id_product) {
 
                            p.setQuantity(p.getQuantity() + 1); 
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                   
                        newProduct.setQuantity(1); 
                        cart.add(newProduct);
                    }
                    
                    session.setAttribute("cart", cart); 
                }
            } catch (NumberFormatException e) {
            }

            response.sendRedirect("home");
            return; 
        }
        
        List<Product> listProduct;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
         
            request.setAttribute("keyword", keyword); 
            
            List<Product> allProducts = Database.getProductDao().findAllProduct();
            listProduct = new ArrayList<>();
            String searchKeyword = keyword.toLowerCase().trim();
            
            for (Product p : allProducts) {
                if (p.getName() != null && p.getName().toLowerCase().contains(searchKeyword)) {
                    listProduct.add(p);
                }
            }
            
        } else {
            listProduct = Database.getProductDao().findAllProduct();
        }
        
        request.setAttribute("listProduct", listProduct);
        request.setAttribute("title", "Home Page...");
        request.getRequestDispatcher("./Views/Home.jsp").include(request, response);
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
