# Testing Guide - Student Fee Management System

## 🧪 Test Plan

This document provides comprehensive testing scenarios for the Student Fee Management System, with special focus on the **Auto-Calculate Due Amount** feature (Enhancement B).

---

## 1. Unit Testing Scenarios

### 1.1 Entity Tests

#### Test: FeeRecord.calculateDueAmount()
```java
@Test
public void testCalculateDueAmount() {
    FeeRecord record = new FeeRecord();
    record.setTotalFees(new BigDecimal("75000.00"));
    record.setAmountPaid(new BigDecimal("50000.00"));
    
    record.calculateDueAmount();
    
    assertEquals(new BigDecimal("25000.00"), record.getDueAmount());
    assertEquals("PARTIAL", record.getStatus());
}
```

#### Test: FeeRecord Status Updates
```java
@Test
public void testStatusUpdateOnFullPayment() {
    FeeRecord record = new FeeRecord();
    record.setTotalFees(new BigDecimal("75000.00"));
    record.setAmountPaid(new BigDecimal("75000.00"));
    
    record.calculateDueAmount();
    
    assertEquals(new BigDecimal("0.00"), record.getDueAmount());
    assertEquals("PAID", record.getStatus());
}
```

### 1.2 DAO Tests

#### Test: Save Fee Record
```java
@Test
public void testSaveFeeRecord() {
    Student student = studentDAO.getStudentById(1L);
    FeeRecord record = new FeeRecord(student, "2023-2024", "Semester 1", new BigDecimal("75000"));
    
    Long id = feeRecordDAO.saveFeeRecord(record);
    
    assertNotNull(id);
    FeeRecord saved = feeRecordDAO.getFeeRecordById(id);
    assertEquals("UNPAID", saved.getStatus());
    assertEquals(new BigDecimal("75000.00"), saved.getDueAmount());
}
```

#### Test: Update Fee Record
```java
@Test
public void testUpdateFeeRecord() {
    FeeRecord record = feeRecordDAO.getFeeRecordById(1L);
    record.setTotalFees(new BigDecimal("80000.00"));
    
    feeRecordDAO.updateFeeRecord(record);
    
    FeeRecord updated = feeRecordDAO.getFeeRecordById(1L);
    assertEquals(new BigDecimal("80000.00"), updated.getTotalFees());
    // Verify due amount was recalculated
}
```

### 1.3 Service Layer Tests

#### Test: Add Payment with Auto-Calculate
```java
@Test
public void testAddPaymentAutoCalculate() {
    FeeService service = new FeeService();
    
    // Initial state: totalFees=75000, amountPaid=0, due=75000
    boolean result = service.addPayment(
        1L, // feeRecordId
        new BigDecimal("25000.00"), // payment amount
        new Date(),
        "CASH",
        null,
        "REC001",
        "First payment",
        "admin"
    );
    
    assertTrue(result);
    
    FeeRecord updated = feeRecordDAO.getFeeRecordById(1L);
    assertEquals(new BigDecimal("25000.00"), updated.getAmountPaid());
    assertEquals(new BigDecimal("50000.00"), updated.getDueAmount()); // AUTO-CALCULATED
    assertEquals("PARTIAL", updated.getStatus());
}
```

#### Test: Overpayment Prevention
```java
@Test(expected = RuntimeException.class)
public void testPreventOverpayment() {
    FeeService service = new FeeService();
    
    // Try to pay more than due amount
    service.addPayment(
        1L,
        new BigDecimal("100000.00"), // More than total fees
        new Date(),
        "CASH",
        null,
        "REC002",
        null,
        "admin"
    );
}
```

---

## 2. Integration Testing

### 2.1 Admin Login Flow

**Test Case: Admin Login - Success**
1. Navigate to `/admin/login.jsp`
2. Enter username: `admin`
3. Enter password: `admin123`
4. Click Login
5. **Expected**: Redirect to `/admin/dashboard.jsp`
6. **Verify**: Admin name displayed in navbar

**Test Case: Admin Login - Failure**
1. Navigate to `/admin/login.jsp`
2. Enter username: `admin`
3. Enter password: `wrongpassword`
4. Click Login
5. **Expected**: Error message displayed
6. **Verify**: "Invalid username or password"

### 2.2 Student Login Flow

**Test Case: Student Login - Success**
1. Navigate to `/student/login.jsp`
2. Enter email: `rahul.sharma@student.edu`
3. Enter password: `student123`
4. Click Login
5. **Expected**: Redirect to `/student/dashboard.jsp`
6. **Verify**: Student name and enrollment number displayed

### 2.3 Fee Record CRUD Operations

**Test Case: Create Fee Record**
1. Login as admin
2. Navigate to Fee Records → Add New
3. Select student: Rahul Sharma
4. Enter Academic Year: 2024-2025
5. Select Semester: Semester 1
6. Enter Total Fees: 80000
7. Click Create
8. **Expected**: Fee record created with:
   - Total Fees: ₹80,000
   - Amount Paid: ₹0
   - Due Amount: ₹80,000
   - Status: UNPAID

**Test Case: Update Fee Record**
1. Open any fee record
2. Click Edit
3. Change Total Fees from 75000 to 80000
4. Click Update
5. **Expected**: Due amount automatically recalculated
6. **Verify**: New due = 80000 - (previous amount paid)

**Test Case: Delete Fee Record**
1. Select a fee record without payments
2. Click Delete
3. Confirm deletion
4. **Expected**: Record deleted successfully
5. **Verify**: Record not in list

### 2.4 Payment Processing (AUTO-CALCULATE FEATURE)

**Test Case: Add First Payment**
1. Select fee record with status UNPAID
2. Click "Add Payment"
3. Enter amount: 30000
4. Select payment mode: CASH
5. Enter receipt number: REC001
6. Click Record Payment
7. **Expected Results**:
   - Payment recorded successfully
   - Amount Paid: ₹30,000 ✅ AUTO-UPDATED
   - Due Amount: ₹45,000 ✅ AUTO-CALCULATED
   - Status: PARTIAL ✅ AUTO-UPDATED
   - Last Payment Date: Today ✅ AUTO-UPDATED

**Test Case: Add Second Payment (Partial)**
1. Open same fee record
2. Click "Add Payment"
3. Enter amount: 20000
4. Select payment mode: UPI
5. Click Record Payment
6. **Expected Results**:
   - Amount Paid: ₹50,000 ✅ CUMULATIVE
   - Due Amount: ₹25,000 ✅ AUTO-CALCULATED
   - Status: PARTIAL (still not fully paid)

**Test Case: Add Final Payment**
1. Open same fee record
2. Click "Add Payment"
3. Enter amount: 25000 (remaining due)
4. Select payment mode: ONLINE
5. Click Record Payment
6. **Expected Results**:
   - Amount Paid: ₹75,000 ✅ EQUALS TOTAL FEES
   - Due Amount: ₹0 ✅ FULLY PAID
   - Status: PAID ✅ AUTO-UPDATED TO PAID

**Test Case: Payment Validation**
1. Try to add payment > due amount
2. Enter amount: 100000 (more than due)
3. Click Record Payment
4. **Expected**: Error message "Payment amount cannot exceed due amount"

### 2.5 Report Generation

**Test Case: Generate All Records Report**
1. Navigate to Reports
2. Select "All Fee Records"
3. Click Generate
4. **Expected**: Table showing all fee records with current status
5. **Verify**: Auto-calculated dues are accurate

**Test Case: Generate Pending Dues Report**
1. Navigate to Reports
2. Select "Pending Dues"
3. Click Generate
4. **Expected**: Only UNPAID and PARTIAL status records shown
5. **Verify**: Due amounts match individual record views

**Test Case: Generate Collection Summary**
1. Navigate to Reports → Summary
2. **Expected**:
   - Total Fees: Sum of all fee records
   - Total Collected: Sum of all payments
   - Total Pending: Difference (auto-calculated)
   - Status-wise count: PAID, PARTIAL, UNPAID
   - Collection Rate: Percentage

---

## 3. Auto-Calculate Due Feature Testing

### 3.1 Test Scenarios for Enhancement B

#### Scenario 1: Single Payment on Fresh Fee Record
```
Initial State:
- Total Fees: ₹75,000
- Amount Paid: ₹0
- Due Amount: ₹75,000
- Status: UNPAID

Action: Add payment of ₹25,000

Expected Result:
- Total Fees: ₹75,000 (unchanged)
- Amount Paid: ₹25,000 ✅ AUTO-UPDATED
- Due Amount: ₹50,000 ✅ AUTO-CALCULATED (75000-25000)
- Status: PARTIAL ✅ AUTO-UPDATED
```

#### Scenario 2: Multiple Payments
```
Initial State:
- Total Fees: ₹75,000
- Amount Paid: ₹25,000
- Due Amount: ₹50,000
- Status: PARTIAL

Action 1: Add payment of ₹30,000

Expected Result:
- Amount Paid: ₹55,000 ✅ AUTO-UPDATED (25000+30000)
- Due Amount: ₹20,000 ✅ AUTO-CALCULATED (75000-55000)
- Status: PARTIAL ✅ STILL PARTIAL

Action 2: Add payment of ₹20,000

Expected Result:
- Amount Paid: ₹75,000 ✅ AUTO-UPDATED (55000+20000)
- Due Amount: ₹0 ✅ AUTO-CALCULATED (75000-75000)
- Status: PAID ✅ AUTO-UPDATED TO PAID
```

#### Scenario 3: Update Total Fees
```
Initial State:
- Total Fees: ₹75,000
- Amount Paid: ₹50,000
- Due Amount: ₹25,000
- Status: PARTIAL

Action: Update Total Fees to ₹80,000

Expected Result:
- Total Fees: ₹80,000
- Amount Paid: ₹50,000 (unchanged)
- Due Amount: ₹30,000 ✅ AUTO-RECALCULATED (80000-50000)
- Status: PARTIAL (unchanged)
```

#### Scenario 4: Delete Payment
```
Initial State:
- Total Fees: ₹75,000
- Amount Paid: ₹50,000
- Due Amount: ₹25,000
- Status: PARTIAL

Action: Delete last payment of ₹25,000

Expected Result:
- Total Fees: ₹75,000 (unchanged)
- Amount Paid: ₹25,000 ✅ AUTO-UPDATED (50000-25000)
- Due Amount: ₹50,000 ✅ AUTO-RECALCULATED (75000-25000)
- Status: PARTIAL (unchanged)
```

---

## 4. Student Portal Testing

### 4.1 Student Dashboard

**Test Case: View Fee Status**
1. Login as student
2. View dashboard
3. **Verify**:
   - Total Paid: Sum of all payments across all fee records
   - Total Dues: Sum of all due amounts (auto-calculated)
   - Fee Records count

**Test Case: View Payment History**
1. Click "View Details" on any fee record
2. **Verify**:
   - All payments listed chronologically
   - Current due amount (auto-calculated) displayed
   - Payment total matches amount paid

---

## 5. Performance Testing

### 5.1 Load Testing

**Test Case: Concurrent Payment Processing**
1. Simulate 10 concurrent payment additions
2. **Expected**: All payments processed correctly
3. **Verify**: Due amounts calculated accurately for each

**Test Case: Large Dataset**
1. Create 100 fee records
2. Add 500 payments
3. Generate reports
4. **Expected**: Response time < 2 seconds
5. **Verify**: All calculations correct

---

## 6. Security Testing

### 6.1 Authentication Tests

**Test Case: Unauthenticated Access**
1. Try to access `/admin/dashboard.jsp` without login
2. **Expected**: Redirect to login page

**Test Case: Student Cannot Access Admin Pages**
1. Login as student
2. Try to access `/admin/fee/`
3. **Expected**: Access denied or redirect

### 6.2 SQL Injection Prevention

**Test Case: SQL Injection in Login**
1. Enter username: `admin' OR '1'='1`
2. **Expected**: Login fails (parameterized queries prevent injection)

---

## 7. Browser Compatibility Testing

Test on the following browsers:
- ✅ Chrome (latest)
- ✅ Firefox (latest)
- ✅ Safari (latest)
- ✅ Edge (latest)

---

## 8. Test Data

### Sample Test Accounts

**Admin:**
- Username: `admin`
- Password: `admin123`

**Students:**
| Email | Password | Enrollment | Course |
|-------|----------|------------|--------|
| rahul.sharma@student.edu | student123 | CS2023001 | B.Tech CS |
| priya.patel@student.edu | student123 | CS2023002 | B.Tech CS |

### Sample Fee Records
- Academic Year: 2023-2024, 2024-2025
- Semesters: 1-8
- Total Fees: ₹70,000 - ₹85,000
- Various statuses: PAID, PARTIAL, UNPAID

---

## 9. Test Execution Checklist

### Pre-Deployment Testing
- [ ] Database initialized with sample data
- [ ] All entity relationships working
- [ ] Auto-calculate feature tested
- [ ] CRUD operations tested
- [ ] Reports generated successfully
- [ ] Student portal accessible
- [ ] Admin portal accessible
- [ ] Payment processing tested
- [ ] Input validation working
- [ ] Error handling tested

### Post-Deployment Testing
- [ ] Application deployed successfully
- [ ] Database connected
- [ ] Login systems working
- [ ] All pages loading correctly
- [ ] CSS styling applied
- [ ] JavaScript functioning
- [ ] Session management working
- [ ] Auto-calculate feature operational
- [ ] Reports accurate
- [ ] No console errors

---

## 10. Bug Report Template

```markdown
**Bug ID**: BUG-001
**Title**: [Brief description]
**Severity**: Critical/High/Medium/Low
**Priority**: P1/P2/P3

**Steps to Reproduce**:
1. Step 1
2. Step 2
3. Step 3

**Expected Result**:
[What should happen]

**Actual Result**:
[What actually happened]

**Screenshots**:
[Attach if applicable]

**Environment**:
- Browser: Chrome 120
- OS: Windows 11
- Server: Tomcat 9.0
- Database: MySQL 8.0
```

---

## 11. Success Criteria

The system passes testing if:
- ✅ All CRUD operations work correctly
- ✅ Auto-calculate feature updates due amount in real-time
- ✅ Status changes automatically (UNPAID → PARTIAL → PAID)
- ✅ Payment validation prevents overpayment
- ✅ Reports show accurate, auto-calculated data
- ✅ Student portal displays correct dues
- ✅ No security vulnerabilities
- ✅ Performance meets benchmarks
- ✅ UI is responsive and user-friendly

---

**Testing completed on**: [Date]
**Tested by**: [Your Name]
**Status**: ✅ PASSED / ❌ FAILED
