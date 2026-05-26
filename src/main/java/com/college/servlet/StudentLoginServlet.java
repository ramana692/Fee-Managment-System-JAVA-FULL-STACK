package com.college.servlet;

import com.college.dao.StudentDAO;
import com.college.entity.Student;
import com.college.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Servlet for student login
 */
public class StudentLoginServlet extends HttpServlet {
    
    private StudentDAO studentDAO;
    
    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to login page
        request.getRequestDispatcher("/student/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        // Validate input
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required");
            request.getRequestDispatcher("/student/login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Hash password for comparison
            String hashedPassword = PasswordUtil.hashPassword(password);
            
            // Authenticate student
            Student student = studentDAO.authenticateStudent(email, hashedPassword);
            
            if (student != null) {
                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                session.setAttribute("studentId", student.getStudentId());
                session.setAttribute("studentName", student.getName());
                session.setAttribute("enrollmentNumber", student.getEnrollmentNumber());
                
                // Redirect to dashboard
                response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp");
            } else {
                request.setAttribute("error", "Invalid email or password");
                request.getRequestDispatcher("/student/login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during login");
            request.getRequestDispatcher("/student/login.jsp").forward(request, response);
        }
    }
}
