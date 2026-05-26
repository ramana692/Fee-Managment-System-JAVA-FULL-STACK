<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="com.college.entity.Payment" %>
<%@ page import="com.college.dao.FeeRecordDAO" %>
<%@ page import="com.college.dao.PaymentDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect(request.getContextPath() + "/student/login.jsp");
        return;
    }
    
    String feeRecordIdParam = request.getParameter("feeRecordId");
    if (feeRecordIdParam == null) {
        response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp");
        return;
    }
    
    Long feeRecordId = Long.parseLong(feeRecordIdParam);
    FeeRecordDAO feeRecordDAO = new FeeRecordDAO();
    FeeRecord feeRecord = feeRecordDAO.getFeeRecordById(feeRecordId);
    
    if (feeRecord == null || !feeRecord.getStudent().getStudentId().equals(student.getStudentId())) {
        response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp");
        return;
    }
    
    PaymentDAO paymentDAO = new PaymentDAO();
    List<Payment> payments = paymentDAO.getPaymentsByFeeRecord(feeRecordId);
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment History</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Payment History</h1>
            <a href="<%= request.getContextPath() %>/student/dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
        </div>
        
        <div class="detail-container">
            <h2>Fee Record Details</h2>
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
            </table>
            
            <h2>Payment Transactions</h2>
            <% if (payments != null && !payments.isEmpty()) { %>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Payment Date</th>
                            <th>Amount</th>
                            <th>Payment Mode</th>
                            <th>Transaction ID</th>
                            <th>Receipt Number</th>
                            <th>Remarks</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Payment payment : payments) { %>
                        <tr>
                            <td><%= sdf.format(payment.getPaymentDate()) %></td>
                            <td class="text-success">₹<%= payment.getAmount() %></td>
                            <td><%= payment.getPaymentMode() %></td>
                            <td><%= payment.getTransactionId() != null ? payment.getTransactionId() : "-" %></td>
                            <td><%= payment.getReceiptNumber() != null ? payment.getReceiptNumber() : "-" %></td>
                            <td><%= payment.getRemarks() != null ? payment.getRemarks() : "-" %></td>
                        </tr>
                        <% } %>
                        <tr class="total-row">
                            <td><strong>Total Payments:</strong></td>
                            <td colspan="5" class="text-success"><strong>₹<%= feeRecord.getAmountPaid() %></strong></td>
                        </tr>
                    </tbody>
                </table>
            <% } else { %>
                <p class="text-muted">No payments recorded yet for this fee record.</p>
            <% } %>
        </div>
    </div>
</body>
</html>
