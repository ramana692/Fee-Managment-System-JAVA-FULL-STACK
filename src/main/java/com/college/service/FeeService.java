package com.college.service;

import com.college.dao.FeeRecordDAO;
import com.college.dao.PaymentDAO;
import com.college.entity.FeeRecord;
import com.college.entity.Payment;
import com.college.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.math.BigDecimal;
import java.util.Date;

/**
 * Service class for managing fee-related operations
 * Includes auto-calculate due amount feature
 */
public class FeeService {
    
    private FeeRecordDAO feeRecordDAO;
    private PaymentDAO paymentDAO;
    
    public FeeService() {
        this.feeRecordDAO = new FeeRecordDAO();
        this.paymentDAO = new PaymentDAO();
    }
    
    /**
     * Add a new payment and auto-calculate due amount
     * This is the enhancement feature - automatically updates due amount
     */
    public boolean addPayment(Long feeRecordId, BigDecimal amount, Date paymentDate, 
                             String paymentMode, String transactionId, String receiptNumber,
                             String remarks, String createdBy) {
        Transaction transaction = null;
        Session session = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            
            // Get the fee record
            FeeRecord feeRecord = session.get(FeeRecord.class, feeRecordId);
            if (feeRecord == null) {
                throw new RuntimeException("Fee record not found");
            }
            
            // Validate payment amount
            if (amount.compareTo(BigDecimal.ZERO) <= 0) {
                throw new RuntimeException("Payment amount must be greater than zero");
            }
            
            // Check if payment exceeds due amount
            if (amount.compareTo(feeRecord.getDueAmount()) > 0) {
                throw new RuntimeException("Payment amount cannot exceed due amount");
            }
            
            // Create new payment
            Payment payment = new Payment();
            payment.setFeeRecord(feeRecord);
            payment.setAmount(amount);
            payment.setPaymentDate(paymentDate);
            payment.setPaymentMode(paymentMode);
            payment.setTransactionId(transactionId);
            payment.setReceiptNumber(receiptNumber);
            payment.setRemarks(remarks);
            payment.setCreatedBy(createdBy);
            payment.setCreatedDate(new Date());
            
            // Save payment
            session.save(payment);
            
            // AUTO-CALCULATE DUE AMOUNT - Enhancement Feature
            BigDecimal newAmountPaid = feeRecord.getAmountPaid().add(amount);
            feeRecord.setAmountPaid(newAmountPaid);
            feeRecord.setLastPaymentDate(paymentDate);
            feeRecord.setUpdatedDate(new Date());
            
            // This method automatically calculates due amount and updates status
            feeRecord.calculateDueAmount();
            
            // Update fee record
            session.update(feeRecord);
            
            transaction.commit();
            return true;
            
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error adding payment: " + e.getMessage());
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
    
    /**
     * Delete a payment and recalculate due amount
     */
    public boolean deletePayment(Long paymentId) {
        Transaction transaction = null;
        Session session = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            
            // Get the payment
            Payment payment = session.get(Payment.class, paymentId);
            if (payment == null) {
                throw new RuntimeException("Payment not found");
            }
            
            // Get associated fee record
            FeeRecord feeRecord = payment.getFeeRecord();
            
            // Remove payment amount from fee record
            BigDecimal newAmountPaid = feeRecord.getAmountPaid().subtract(payment.getAmount());
            feeRecord.setAmountPaid(newAmountPaid);
            feeRecord.setUpdatedDate(new Date());
            
            // AUTO-RECALCULATE DUE AMOUNT
            feeRecord.calculateDueAmount();
            
            // Delete payment
            session.delete(payment);
            
            // Update fee record
            session.update(feeRecord);
            
            transaction.commit();
            return true;
            
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error deleting payment: " + e.getMessage());
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
    
    /**
     * Update fee record total fees and recalculate due amount
     */
    public boolean updateTotalFees(Long feeRecordId, BigDecimal newTotalFees) {
        Transaction transaction = null;
        Session session = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            
            FeeRecord feeRecord = session.get(FeeRecord.class, feeRecordId);
            if (feeRecord == null) {
                throw new RuntimeException("Fee record not found");
            }
            
            if (newTotalFees.compareTo(BigDecimal.ZERO) <= 0) {
                throw new RuntimeException("Total fees must be greater than zero");
            }
            
            feeRecord.setTotalFees(newTotalFees);
            feeRecord.setUpdatedDate(new Date());
            
            // AUTO-RECALCULATE DUE AMOUNT
            feeRecord.calculateDueAmount();
            
            session.update(feeRecord);
            transaction.commit();
            return true;
            
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error updating total fees: " + e.getMessage());
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
    
    /**
     * Get payment summary for a fee record
     */
    public String getPaymentSummary(Long feeRecordId) {
        FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(feeRecordId);
        if (feeRecord == null) {
            return "Fee record not found";
        }
        
        StringBuilder summary = new StringBuilder();
        summary.append("Student: ").append(feeRecord.getStudent().getName()).append("\n");
        summary.append("Academic Year: ").append(feeRecord.getAcademicYear()).append("\n");
        summary.append("Semester: ").append(feeRecord.getSemester()).append("\n");
        summary.append("Total Fees: ₹").append(feeRecord.getTotalFees()).append("\n");
        summary.append("Amount Paid: ₹").append(feeRecord.getAmountPaid()).append("\n");
        summary.append("Due Amount: ₹").append(feeRecord.getDueAmount()).append("\n");
        summary.append("Status: ").append(feeRecord.getStatus()).append("\n");
        
        if (feeRecord.getLastPaymentDate() != null) {
            summary.append("Last Payment Date: ").append(feeRecord.getLastPaymentDate()).append("\n");
        }
        
        return summary.toString();
    }
    
    /**
     * Calculate total outstanding dues for a student
     */
    public BigDecimal calculateTotalDues(Long studentId) {
        var feeRecords = feeRecordDAO.getFeeRecordsByStudent(studentId);
        if (feeRecords == null || feeRecords.isEmpty()) {
            return BigDecimal.ZERO;
        }
        
        BigDecimal totalDues = BigDecimal.ZERO;
        for (FeeRecord record : feeRecords) {
            if (record.getDueAmount() != null) {
                totalDues = totalDues.add(record.getDueAmount());
            }
        }
        
        return totalDues;
    }
    
    /**
     * Calculate total fees paid by a student
     */
    public BigDecimal calculateTotalPaid(Long studentId) {
        var feeRecords = feeRecordDAO.getFeeRecordsByStudent(studentId);
        if (feeRecords == null || feeRecords.isEmpty()) {
            return BigDecimal.ZERO;
        }
        
        BigDecimal totalPaid = BigDecimal.ZERO;
        for (FeeRecord record : feeRecords) {
            if (record.getAmountPaid() != null) {
                totalPaid = totalPaid.add(record.getAmountPaid());
            }
        }
        
        return totalPaid;
    }
}
