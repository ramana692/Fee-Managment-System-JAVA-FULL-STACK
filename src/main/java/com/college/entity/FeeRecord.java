package com.college.entity;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;
import java.util.HashSet;
import java.util.Set;

/**
 * FeeRecord Entity - Represents a student's fee record
 */
@Entity
@Table(name = "fee_records")
public class FeeRecord {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "fee_record_id")
    private Long feeRecordId;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "student_id", nullable = false)
    private Student student;
    
    @Column(name = "academic_year", nullable = false, length = 20)
    private String academicYear;
    
    @Column(name = "semester", nullable = false, length = 20)
    private String semester;
    
    @Column(name = "total_fees", nullable = false, precision = 10, scale = 2)
    private BigDecimal totalFees;
    
    @Column(name = "amount_paid", nullable = false, precision = 10, scale = 2)
    private BigDecimal amountPaid;
    
    @Column(name = "due_amount", nullable = false, precision = 10, scale = 2)
    private BigDecimal dueAmount;
    
    @Column(name = "last_payment_date")
    @Temporal(TemporalType.DATE)
    private Date lastPaymentDate;
    
    @Column(name = "created_date", nullable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdDate;
    
    @Column(name = "updated_date")
    @Temporal(TemporalType.TIMESTAMP)
    private Date updatedDate;
    
    @Column(name = "status", length = 20)
    private String status; // PAID, PARTIAL, UNPAID
    
    @Column(name = "remarks", length = 500)
    private String remarks;
    
    // One fee record can have multiple payments
    @OneToMany(mappedBy = "feeRecord", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<Payment> payments = new HashSet<>();
    
    // Constructors
    public FeeRecord() {
        this.createdDate = new Date();
        this.amountPaid = BigDecimal.ZERO;
    }
    
    public FeeRecord(Student student, String academicYear, String semester, BigDecimal totalFees) {
        this.student = student;
        this.academicYear = academicYear;
        this.semester = semester;
        this.totalFees = totalFees;
        this.amountPaid = BigDecimal.ZERO;
        this.dueAmount = totalFees;
        this.createdDate = new Date();
        this.status = "UNPAID";
    }
    
    // Getters and Setters
    public Long getFeeRecordId() {
        return feeRecordId;
    }
    
    public void setFeeRecordId(Long feeRecordId) {
        this.feeRecordId = feeRecordId;
    }
    
    public Student getStudent() {
        return student;
    }
    
    public void setStudent(Student student) {
        this.student = student;
    }
    
    public String getAcademicYear() {
        return academicYear;
    }
    
    public void setAcademicYear(String academicYear) {
        this.academicYear = academicYear;
    }
    
    public String getSemester() {
        return semester;
    }
    
    public void setSemester(String semester) {
        this.semester = semester;
    }
    
    public BigDecimal getTotalFees() {
        return totalFees;
    }
    
    public void setTotalFees(BigDecimal totalFees) {
        this.totalFees = totalFees;
    }
    
    public BigDecimal getAmountPaid() {
        return amountPaid;
    }
    
    public void setAmountPaid(BigDecimal amountPaid) {
        this.amountPaid = amountPaid;
    }
    
    public BigDecimal getDueAmount() {
        return dueAmount;
    }
    
    public void setDueAmount(BigDecimal dueAmount) {
        this.dueAmount = dueAmount;
    }
    
    public Date getLastPaymentDate() {
        return lastPaymentDate;
    }
    
    public void setLastPaymentDate(Date lastPaymentDate) {
        this.lastPaymentDate = lastPaymentDate;
    }
    
    public Date getCreatedDate() {
        return createdDate;
    }
    
    public void setCreatedDate(Date createdDate) {
        this.createdDate = createdDate;
    }
    
    public Date getUpdatedDate() {
        return updatedDate;
    }
    
    public void setUpdatedDate(Date updatedDate) {
        this.updatedDate = updatedDate;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getRemarks() {
        return remarks;
    }
    
    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }
    
    public Set<Payment> getPayments() {
        return payments;
    }
    
    public void setPayments(Set<Payment> payments) {
        this.payments = payments;
    }
    
    /**
     * Auto-calculate due amount based on total fees and amount paid
     */
    public void calculateDueAmount() {
        this.dueAmount = this.totalFees.subtract(this.amountPaid);
        updateStatus();
    }
    
    /**
     * Update status based on payment
     */
    private void updateStatus() {
        if (this.dueAmount.compareTo(BigDecimal.ZERO) == 0) {
            this.status = "PAID";
        } else if (this.amountPaid.compareTo(BigDecimal.ZERO) > 0) {
            this.status = "PARTIAL";
        } else {
            this.status = "UNPAID";
        }
    }
    
    @Override
    public String toString() {
        return "FeeRecord{" +
                "feeRecordId=" + feeRecordId +
                ", studentId=" + (student != null ? student.getStudentId() : null) +
                ", academicYear='" + academicYear + '\'' +
                ", semester='" + semester + '\'' +
                ", totalFees=" + totalFees +
                ", amountPaid=" + amountPaid +
                ", dueAmount=" + dueAmount +
                ", status='" + status + '\'' +
                '}';
    }
}
