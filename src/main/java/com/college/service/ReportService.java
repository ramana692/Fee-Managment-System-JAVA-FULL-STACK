package com.college.service;

import com.college.dao.FeeRecordDAO;
import com.college.entity.FeeRecord;

import java.math.BigDecimal;
import java.util.*;

/**
 * Service class for generating reports
 */
public class ReportService {
    
    private FeeRecordDAO feeRecordDAO;
    
    public ReportService() {
        this.feeRecordDAO = new FeeRecordDAO();
    }
    
    /**
     * Generate fee status report for all students
     */
    public List<FeeRecord> generateFeeStatusReport() {
        return feeRecordDAO.getAllFeeRecords();
    }
    
    /**
     * Generate pending dues report
     */
    public List<FeeRecord> generatePendingDuesReport() {
        return feeRecordDAO.getPendingFeeRecords();
    }
    
    /**
     * Generate report by academic year
     */
    public List<FeeRecord> generateYearwiseReport(String academicYear) {
        return feeRecordDAO.getFeeRecordsByAcademicYear(academicYear);
    }
    
    /**
     * Generate report by status
     */
    public List<FeeRecord> generateStatusReport(String status) {
        return feeRecordDAO.getFeeRecordsByStatus(status);
    }
    
    /**
     * Calculate total collection
     */
    public Map<String, BigDecimal> calculateCollectionSummary() {
        List<FeeRecord> allRecords = feeRecordDAO.getAllFeeRecords();
        
        BigDecimal totalFees = BigDecimal.ZERO;
        BigDecimal totalCollected = BigDecimal.ZERO;
        BigDecimal totalPending = BigDecimal.ZERO;
        
        if (allRecords != null) {
            for (FeeRecord record : allRecords) {
                totalFees = totalFees.add(record.getTotalFees());
                totalCollected = totalCollected.add(record.getAmountPaid());
                totalPending = totalPending.add(record.getDueAmount());
            }
        }
        
        Map<String, BigDecimal> summary = new HashMap<>();
        summary.put("totalFees", totalFees);
        summary.put("totalCollected", totalCollected);
        summary.put("totalPending", totalPending);
        
        return summary;
    }
    
    /**
     * Get collection summary by status
     */
    public Map<String, Integer> getStatusWiseCount() {
        Map<String, Integer> statusCount = new HashMap<>();
        
        List<FeeRecord> paidRecords = feeRecordDAO.getFeeRecordsByStatus("PAID");
        List<FeeRecord> partialRecords = feeRecordDAO.getFeeRecordsByStatus("PARTIAL");
        List<FeeRecord> unpaidRecords = feeRecordDAO.getFeeRecordsByStatus("UNPAID");
        
        statusCount.put("PAID", paidRecords != null ? paidRecords.size() : 0);
        statusCount.put("PARTIAL", partialRecords != null ? partialRecords.size() : 0);
        statusCount.put("UNPAID", unpaidRecords != null ? unpaidRecords.size() : 0);
        
        return statusCount;
    }
}
