package com.college.dao;

import com.college.entity.FeeRecord;
import com.college.entity.Student;
import com.college.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.Date;
import java.util.List;

/**
 * DAO class for FeeRecord entity operations
 */
public class FeeRecordDAO {
    
    /**
     * Save a new fee record
     */
    public Long saveFeeRecord(FeeRecord feeRecord) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            feeRecord.setCreatedDate(new Date());
            feeRecord.calculateDueAmount(); // Auto-calculate due amount
            Long id = (Long) session.save(feeRecord);
            transaction.commit();
            return id;
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error saving fee record: " + e.getMessage());
        }
    }
    
    /**
     * Update an existing fee record
     */
    public void updateFeeRecord(FeeRecord feeRecord) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            feeRecord.setUpdatedDate(new Date());
            feeRecord.calculateDueAmount(); // Auto-calculate due amount
            session.update(feeRecord);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error updating fee record: " + e.getMessage());
        }
    }
    
    /**
     * Delete a fee record by ID
     */
    public void deleteFeeRecord(Long feeRecordId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            FeeRecord feeRecord = session.get(FeeRecord.class, feeRecordId);
            if (feeRecord != null) {
                session.delete(feeRecord);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error deleting fee record: " + e.getMessage());
        }
    }
    
    /**
     * Get fee record by ID
     */
    public FeeRecord getFeeRecordById(Long feeRecordId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(FeeRecord.class, feeRecordId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get all fee records
     */
    public List<FeeRecord> getAllFeeRecords() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM FeeRecord ORDER BY createdDate DESC", FeeRecord.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get fee records by student ID
     */
    public List<FeeRecord> getFeeRecordsByStudent(Long studentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE student.studentId = :studentId ORDER BY academicYear DESC, semester DESC", 
                FeeRecord.class);
            query.setParameter("studentId", studentId);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get fee records by status
     */
    public List<FeeRecord> getFeeRecordsByStatus(String status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE status = :status ORDER BY createdDate DESC", FeeRecord.class);
            query.setParameter("status", status);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get fee records by academic year
     */
    public List<FeeRecord> getFeeRecordsByAcademicYear(String academicYear) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE academicYear = :academicYear ORDER BY student.name", 
                FeeRecord.class);
            query.setParameter("academicYear", academicYear);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get pending fee records (UNPAID or PARTIAL)
     */
    public List<FeeRecord> getPendingFeeRecords() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE status IN ('UNPAID', 'PARTIAL') ORDER BY createdDate DESC", 
                FeeRecord.class);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Search fee records by student name
     */
    public List<FeeRecord> searchFeeRecordsByStudentName(String studentName) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE student.name LIKE :studentName ORDER BY createdDate DESC", 
                FeeRecord.class);
            query.setParameter("studentName", "%" + studentName + "%");
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * Get fee record for a specific student, academic year, and semester
     */
    public FeeRecord getFeeRecord(Long studentId, String academicYear, String semester) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<FeeRecord> query = session.createQuery(
                "FROM FeeRecord WHERE student.studentId = :studentId AND academicYear = :academicYear " +
                "AND semester = :semester", FeeRecord.class);
            query.setParameter("studentId", studentId);
            query.setParameter("academicYear", academicYear);
            query.setParameter("semester", semester);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
