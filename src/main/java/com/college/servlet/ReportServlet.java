package com.college.servlet;

import com.college.entity.FeeRecord;
import com.college.service.ReportService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * Servlet for generating reports
 */
public class ReportServlet extends HttpServlet {
    
    private ReportService reportService;
    
    @Override
    public void init() throws ServletException {
        reportService = new ReportService();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }
        
        String reportType = request.getParameter("type");
        
        try {
            if (reportType == null || reportType.equals("all")) {
                generateAllReport(request, response);
            } else if (reportType.equals("pending")) {
                generatePendingReport(request, response);
            } else if (reportType.equals("summary")) {
                generateSummaryReport(request, response);
            } else if (reportType.equals("year")) {
                generateYearReport(request, response);
            } else {
                generateAllReport(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/admin/error.jsp").forward(request, response);
        }
    }
    
    private void generateAllReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<FeeRecord> feeRecords = reportService.generateFeeStatusReport();
        request.setAttribute("feeRecords", feeRecords);
        request.setAttribute("reportTitle", "All Fee Records Report");
        request.getRequestDispatcher("/admin/report.jsp").forward(request, response);
    }
    
    private void generatePendingReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<FeeRecord> feeRecords = reportService.generatePendingDuesReport();
        request.setAttribute("feeRecords", feeRecords);
        request.setAttribute("reportTitle", "Pending Dues Report");
        request.getRequestDispatcher("/admin/report.jsp").forward(request, response);
    }
    
    private void generateSummaryReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Map<String, BigDecimal> summary = reportService.calculateCollectionSummary();
        Map<String, Integer> statusCount = reportService.getStatusWiseCount();
        
        request.setAttribute("summary", summary);
        request.setAttribute("statusCount", statusCount);
        request.setAttribute("reportTitle", "Collection Summary Report");
        request.getRequestDispatcher("/admin/report-summary.jsp").forward(request, response);
    }
    
    private void generateYearReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String academicYear = request.getParameter("year");
        List<FeeRecord> feeRecords = reportService.generateYearwiseReport(academicYear);
        request.setAttribute("feeRecords", feeRecords);
        request.setAttribute("reportTitle", "Report for Academic Year: " + academicYear);
        request.getRequestDispatcher("/admin/report.jsp").forward(request, response);
    }
}
