package com.college.servlet;

import com.college.dao.AdminDAO;
import com.college.entity.Admin;
import com.college.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Servlet for admin login
 */
public class AdminLoginServlet extends HttpServlet {
    
    private AdminDAO adminDAO;
    
    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to login page
        request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validate input
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Hash password for comparison
            String hashedPassword = PasswordUtil.hashPassword(password);
            
            // Authenticate admin
            Admin admin = adminDAO.authenticateAdmin(username, hashedPassword);
            
            if (admin != null) {
                // Update last login
                adminDAO.updateLastLogin(admin.getAdminId());
                
                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("admin", admin);
                session.setAttribute("adminId", admin.getAdminId());
                session.setAttribute("adminName", admin.getFullName());
                session.setAttribute("role", admin.getRole());
                
                // Redirect to dashboard
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            } else {
                request.setAttribute("error", "Invalid username or password");
                request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during login");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
        }
    }
}
