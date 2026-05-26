package com.college.entity;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

/**
 * Payment Entity - Represents individual payments made against a fee record
 */
@Entity
@Table(name = "payments")
public class Payment {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "payment_id")
    private Long paymentId;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "fee_record_id", nullable = false)
    private FeeRecord feeRecord;
    
    @Column(name = "amount", nullable = false, precision = 10, scale = 2)
    private BigDecimal amount;
    
    @Column(name = "payment_date", nullable = false)
    @Temporal(TemporalType.DATE)
    private Date paymentDate;
    
    @Column(name = "payment_mode", length = 50)
    private String paymentMode; // CASH, CARD, UPI, CHEQUE, ONLINE
    
    @Column(name = "transaction_id", length = 100)
    private String transactionId;
    
    @Column(name = "receipt_number", length = 50)
    private String receiptNumber;
    
    @Column(name = "remarks", length = 500)
    private String remarks;
    
    @Column(name = "created_date", nullable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdDate;
    
    @Column(name = "created_by", length = 100)
    private String createdBy; // Admin username who created the payment
    
    // Constructors
    public Payment() {
        this.createdDate = new Date();
        this.paymentDate = new Date();
    }
    
    public Payment(FeeRecord feeRecord, BigDecimal amount, Date paymentDate, 
                   String paymentMode, String createdBy) {
        this.feeRecord = feeRecord;
        this.amount = amount;
        this.paymentDate = paymentDate;
        this.paymentMode = paymentMode;
        this.createdBy = createdBy;
        this.createdDate = new Date();
    }
    
    // Getters and Setters
    public Long getPaymentId() {
        return paymentId;
    }
    
    public void setPaymentId(Long paymentId) {
        this.paymentId = paymentId;
    }
    
    public FeeRecord getFeeRecord() {
        return feeRecord;
    }
    
    public void setFeeRecord(FeeRecord feeRecord) {
        this.feeRecord = feeRecord;
    }
    
    public BigDecimal getAmount() {
        return amount;
    }
    
    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }
    
    public Date getPaymentDate() {
        return paymentDate;
    }
    
    public void setPaymentDate(Date paymentDate) {
        this.paymentDate = paymentDate;
    }
    
    public String getPaymentMode() {
        return paymentMode;
    }
    
    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }
    
    public String getTransactionId() {
        return transactionId;
    }
    
    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }
    
    public String getReceiptNumber() {
        return receiptNumber;
    }
    
    public void setReceiptNumber(String receiptNumber) {
        this.receiptNumber = receiptNumber;
    }
    
    public String getRemarks() {
        return remarks;
    }
    
    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }
    
    public Date getCreatedDate() {
        return createdDate;
    }
    
    public void setCreatedDate(Date createdDate) {
        this.createdDate = createdDate;
    }
    
    public String getCreatedBy() {
        return createdBy;
    }
    
    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }
    
    @Override
    public String toString() {
        return "Payment{" +
                "paymentId=" + paymentId +
                ", feeRecordId=" + (feeRecord != null ? feeRecord.getFeeRecordId() : null) +
                ", amount=" + amount +
                ", paymentDate=" + paymentDate +
                ", paymentMode='" + paymentMode + '\'' +
                ", transactionId='" + transactionId + '\'' +
                ", receiptNumber='" + receiptNumber + '\'' +
                '}';
    }
}
