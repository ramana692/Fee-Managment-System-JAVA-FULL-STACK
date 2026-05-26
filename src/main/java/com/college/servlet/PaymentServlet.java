package com.college.servlet;

import com.college.dao.FeeRecordDAO;
import com.college.entity.FeeRecord;
import com.college.service.FeeService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * Servlet for managing payments
 * Uses FeeService with auto-calculate due feature
 */
public class PaymentServlet extends HttpServlet {
    
    private FeeService feeService;
    private FeeRecordDAO feeRecordDAO;
    
    @Override
    public void init() throws ServletException {
        feeService = new FeeService();
        feeRecordDAO = new FeeRecordDAO();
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
                // Show payment form
                showPaymentForm(request, response);
            } else if (pathInfo.equals("/add")) {
                // Show add payment form
                showPaymentForm(request, response);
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
                // Add new payment - uses auto-calculate due feature
                addPayment(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/admin/error.jsp").forward(request, response);
        }
    }
    
    private void showPaymentForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String feeRecordIdParam = request.getParameter("feeRecordId");
        if (feeRecordIdParam != null) {
            Long feeRecordId = Long.parseLong(feeRecordIdParam);
            FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(feeRecordId);
            request.setAttribute("feeRecord", feeRecord);
        }
        
        request.getRequestDispatcher("/admin/payment-add.jsp").forward(request, response);
    }
    
    private void addPayment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long feeRecordId = Long.parseLong(request.getParameter("feeRecordId"));
            BigDecimal amount = new BigDecimal(request.getParameter("amount"));
            String paymentDateStr = request.getParameter("paymentDate");
            String paymentMode = request.getParameter("paymentMode");
            String transactionId = request.getParameter("transactionId");
            String receiptNumber = request.getParameter("receiptNumber");
            String remarks = request.getParameter("remarks");
            
            // Get admin username
            HttpSession session = request.getSession();
            String createdBy = (String) session.getAttribute("adminName");
            
            // Parse payment date
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date paymentDate = sdf.parse(paymentDateStr);
            
            // Add payment using FeeService - AUTO-CALCULATE DUE FEATURE
            boolean success = feeService.addPayment(
                feeRecordId, amount, paymentDate, paymentMode, 
                transactionId, receiptNumber, remarks, createdBy
            );
            
            if (success) {
                response.sendRedirect(request.getContextPath() + 
                    "/admin/fee/view?id=" + feeRecordId + "&success=payment-added");
            } else {
                request.setAttribute("error", "Failed to add payment");
                showPaymentForm(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding payment: " + e.getMessage());
            showPaymentForm(request, response);
        }
    }
}
