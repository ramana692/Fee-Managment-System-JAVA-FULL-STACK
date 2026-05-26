package com.college.dao;

import com.college.entity.Payment;
import com.college.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.Date;
import java.util.List;

/**
 * DAO class for Payment entity operations
 */
public class PaymentDAO {
    
    /**
     * Save a new payment
     */
    public Long savePayment(Payment payment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            payment.setCreatedDate(new Date());
            Long id = (Long) session.save(payment);
            transaction.commit();
            return id;
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error saving payment: " + e.getMessage());
        }
    }
    
    /**
     * Update an existing payment
     */
    public void updatePayment(Payment payment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.update(payment);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error updating payment: " + e.getMessage());
        }
    }
    
    /**
     * Delete a payment by ID
     */
    public void deletePayment(Long paymentId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Payment payment = session.get(Payment.class, paymentId);
            if (payment != null) {
                session.delete(payment);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error deleting payment: " + e.getMessage());
        }
    }
    
    /**
     * Get payment by ID
     */
    public Payment getPaymentById(Long paymentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Payment.class, paymentId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get all payments
     */
    public List<Payment> getAllPayments() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Payment ORDER BY paymentDate DESC", Payment.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get payments by fee record ID
     */
    public List<Payment> getPaymentsByFeeRecord(Long feeRecordId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE feeRecord.feeRecordId = :feeRecordId ORDER BY paymentDate DESC", 
                Payment.class);
            query.setParameter("feeRecordId", feeRecordId);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get payments by student ID
     */
    public List<Payment> getPaymentsByStudent(Long studentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment p WHERE p.feeRecord.student.studentId = :studentId " +
                "ORDER BY p.paymentDate DESC", Payment.class);
            query.setParameter("studentId", studentId);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get payments by date range
     */
    public List<Payment> getPaymentsByDateRange(Date startDate, Date endDate) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE paymentDate BETWEEN :startDate AND :endDate " +
                "ORDER BY paymentDate DESC", Payment.class);
            query.setParameter("startDate", startDate);
            query.setParameter("endDate", endDate);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get payments by payment mode
     */
    public List<Payment> getPaymentsByMode(String paymentMode) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE paymentMode = :paymentMode ORDER BY paymentDate DESC", 
                Payment.class);
            query.setParameter("paymentMode", paymentMode);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get payment by receipt number
     */
    public Payment getPaymentByReceiptNumber(String receiptNumber) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE receiptNumber = :receiptNumber", Payment.class);
            query.setParameter("receiptNumber", receiptNumber);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
