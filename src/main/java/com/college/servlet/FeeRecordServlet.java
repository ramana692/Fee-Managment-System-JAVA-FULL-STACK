package com.college.servlet;

import com.college.dao.FeeRecordDAO;
import com.college.dao.StudentDAO;
import com.college.entity.FeeRecord;
import com.college.entity.Student;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * Servlet for managing fee records
 */
public class FeeRecordServlet extends HttpServlet {
    
    private FeeRecordDAO feeRecordDAO;
    private StudentDAO studentDAO;
    
    @Override
    public void init() throws ServletException {
        feeRecordDAO = new FeeRecordDAO();
        studentDAO = new StudentDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                // List all fee records
                listFeeRecords(request, response);
            } else if (pathInfo.equals("/add")) {
                // Show add fee record form
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                // Show edit fee record form
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                // Delete fee record
                deleteFeeRecord(request, response);
            } else if (pathInfo.equals("/view")) {
                // View fee record details
                viewFeeRecord(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/admin/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo.equals("/add")) {
                // Add new fee record
                addFeeRecord(request, response);
            } else if (pathInfo.equals("/edit")) {
                // Update fee record
                updateFeeRecord(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/admin/error.jsp").forward(request, response);
        }
    }
    
    private void listFeeRecords(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<FeeRecord> feeRecords = feeRecordDAO.getAllFeeRecords();
        request.setAttribute("feeRecords", feeRecords);
        request.getRequestDispatcher("/admin/fee-list.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getActiveStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/admin/fee-add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(id);
        request.setAttribute("feeRecord", feeRecord);
        request.getRequestDispatcher("/admin/fee-edit.jsp").forward(request, response);
    }
    
    private void viewFeeRecord(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(id);
        request.setAttribute("feeRecord", feeRecord);
        request.getRequestDispatcher("/admin/fee-view.jsp").forward(request, response);
    }
    
    private void addFeeRecord(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long studentId = Long.parseLong(request.getParameter("studentId"));
        String academicYear = request.getParameter("academicYear");
        String semester = request.getParameter("semester");
        BigDecimal totalFees = new BigDecimal(request.getParameter("totalFees"));
        String remarks = request.getParameter("remarks");
        
        Student student = studentDAO.getStudentById(studentId);
        if (student == null) {
            request.setAttribute("error", "Student not found");
            showAddForm(request, response);
            return;
        }
        
        FeeRecord feeRecord = new FeeRecord(student, academicYear, semester, totalFees);
        feeRecord.setRemarks(remarks);
        
        feeRecordDAO.saveFeeRecord(feeRecord);
        
        response.sendRedirect(request.getContextPath() + "/admin/fee/?success=added");
    }
    
    private void updateFeeRecord(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        String academicYear = request.getParameter("academicYear");
        String semester = request.getParameter("semester");
        BigDecimal totalFees = new BigDecimal(request.getParameter("totalFees"));
        String remarks = request.getParameter("remarks");
        
        FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(id);
        if (feeRecord == null) {
            request.setAttribute("error", "Fee record not found");
            listFeeRecords(request, response);
            return;
        }
        
        feeRecord.setAcademicYear(academicYear);
        feeRecord.setSemester(semester);
        feeRecord.setTotalFees(totalFees);
        feeRecord.setRemarks(remarks);
        
        feeRecordDAO.updateFeeRecord(feeRecord);
        
        response.sendRedirect(request.getContextPath() + "/admin/fee/?success=updated");
    }
    
    private void deleteFeeRecord(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        feeRecordDAO.deleteFeeRecord(id);
        
        response.sendRedirect(request.getContextPath() + "/admin/fee/?success=deleted");
    }
}
