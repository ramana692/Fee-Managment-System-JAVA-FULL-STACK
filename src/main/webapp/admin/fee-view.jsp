<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="com.college.entity.Payment" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.college.dao.PaymentDAO" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    FeeRecord feeRecord = (FeeRecord) request.getAttribute("feeRecord");
    if (feeRecord == null) {
        response.sendRedirect(request.getContextPath() + "/admin/fee/");
        return;
    }
    
    // Get payments for this fee record
    PaymentDAO paymentDAO = new PaymentDAO();
    List<Payment> payments = paymentDAO.getPaymentsByFeeRecord(feeRecord.getFeeRecordId());
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Fee Record - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Fee Record Details</h1>
            <div class="header-actions">
                <a href="<%= request.getContextPath() %>/admin/payment/add?feeRecordId=<%= feeRecord.getFeeRecordId() %>" 
                   class="btn btn-success">Add Payment</a>
                <a href="<%= request.getContextPath() %>/admin/fee/edit?id=<%= feeRecord.getFeeRecordId() %>" 
                   class="btn btn-warning">Edit</a>
                <a href="<%= request.getContextPath() %>/admin/fee/" class="btn btn-secondary">Back</a>
            </div>
        </div>
        
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                Payment added successfully! Due amount has been auto-calculated.
            </div>
        <% } %>
        
        <div class="detail-container">
            <h2>Student Information</h2>
            <table class="detail-table">
                <tr>
                    <th>Student Name:</th>
                    <td><%= feeRecord.getStudent().getName() %></td>
                </tr>
                <tr>
                    <th>Enrollment Number:</th>
                    <td><%= feeRecord.getStudent().getEnrollmentNumber() %></td>
                </tr>
                <tr>
                    <th>Course:</th>
                    <td><%= feeRecord.getStudent().getCourse() %></td>
                </tr>
                <tr>
                    <th>Email:</th>
                    <td><%= feeRecord.getStudent().getEmail() %></td>
                </tr>
            </table>
            
            <h2>Fee Details</h2>
            <table class="detail-table">
                <tr>
                    <th>Academic Year:</th>
                    <td><%= feeRecord.getAcademicYear() %></td>
                </tr>
                <tr>
                    <th>Semester:</th>
                    <td><%= feeRecord.getSemester() %></td>
                </tr>
                <tr>
                    <th>Total Fees:</th>
                    <td class="text-primary">₹<%= feeRecord.getTotalFees() %></td>
                </tr>
                <tr>
                    <th>Amount Paid:</th>
                    <td class="text-success">₹<%= feeRecord.getAmountPaid() %></td>
                </tr>
                <tr>
                    <th>Due Amount:</th>
                    <td class="<%= feeRecord.getDueAmount().compareTo(java.math.BigDecimal.ZERO) > 0 ? "text-danger" : "text-success" %>">
                        <strong>₹<%= feeRecord.getDueAmount() %></strong>
                    </td>
                </tr>
                <tr>
                    <th>Status:</th>
                    <td><span class="badge badge-<%= feeRecord.getStatus().toLowerCase() %>"><%= feeRecord.getStatus() %></span></td>
                </tr>
                <% if (feeRecord.getLastPaymentDate() != null) { %>
                <tr>
                    <th>Last Payment Date:</th>
                    <td><%= sdf.format(feeRecord.getLastPaymentDate()) %></td>
                </tr>
                <% } %>
                <% if (feeRecord.getRemarks() != null && !feeRecord.getRemarks().isEmpty()) { %>
                <tr>
                    <th>Remarks:</th>
                    <td><%= feeRecord.getRemarks() %></td>
                </tr>
                <% } %>
            </table>
            
            <h2>Payment History</h2>
            <% if (payments != null && !payments.isEmpty()) { %>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Receipt No.</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Payment Mode</th>
                            <th>Transaction ID</th>
                            <th>Created By</th>
                            <th>Remarks</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Payment payment : payments) { %>
                        <tr>
                            <td><%= payment.getReceiptNumber() != null ? payment.getReceiptNumber() : "-" %></td>
                            <td><%= sdf.format(payment.getPaymentDate()) %></td>
                            <td class="text-success">₹<%= payment.getAmount() %></td>
                            <td><%= payment.getPaymentMode() %></td>
                            <td><%= payment.getTransactionId() != null ? payment.getTransactionId() : "-" %></td>
                            <td><%= payment.getCreatedBy() %></td>
                            <td><%= payment.getRemarks() != null ? payment.getRemarks() : "-" %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <p class="text-muted">No payments recorded yet.</p>
            <% } %>
        </div>
    </div>
</body>
</html>
