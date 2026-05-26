<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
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
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String today = sdf.format(new Date());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Payment - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Add Payment</h1>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <div class="info-box">
            <h3>Fee Record Information</h3>
            <p><strong>Student:</strong> <%= feeRecord.getStudent().getName() %> (<%= feeRecord.getStudent().getEnrollmentNumber() %>)</p>
            <p><strong>Academic Year:</strong> <%= feeRecord.getAcademicYear() %> - <%= feeRecord.getSemester() %></p>
            <p><strong>Total Fees:</strong> ₹<%= feeRecord.getTotalFees() %></p>
            <p><strong>Amount Paid:</strong> ₹<%= feeRecord.getAmountPaid() %></p>
            <p><strong>Due Amount:</strong> <span class="text-danger">₹<%= feeRecord.getDueAmount() %></span></p>
        </div>
        
        <div class="form-container">
            <form action="<%= request.getContextPath() %>/admin/payment/add" method="post" onsubmit="return validatePayment()">
                <input type="hidden" name="feeRecordId" value="<%= feeRecord.getFeeRecordId() %>">
                
                <div class="form-group">
                    <label for="amount">Payment Amount (₹): *</label>
                    <input type="number" id="amount" name="amount" 
                           step="0.01" min="0.01" max="<%= feeRecord.getDueAmount() %>" required>
                    <small class="form-text">Maximum amount: ₹<%= feeRecord.getDueAmount() %></small>
                </div>
                
                <div class="form-group">
                    <label for="paymentDate">Payment Date: *</label>
                    <input type="date" id="paymentDate" name="paymentDate" 
                           value="<%= today %>" max="<%= today %>" required>
                </div>
                
                <div class="form-group">
                    <label for="paymentMode">Payment Mode: *</label>
                    <select id="paymentMode" name="paymentMode" required>
                        <option value="">-- Select Payment Mode --</option>
                        <option value="CASH">Cash</option>
                        <option value="CARD">Card</option>
                        <option value="UPI">UPI</option>
                        <option value="CHEQUE">Cheque</option>
                        <option value="ONLINE">Online Transfer</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="transactionId">Transaction ID:</label>
                    <input type="text" id="transactionId" name="transactionId">
                </div>
                
                <div class="form-group">
                    <label for="receiptNumber">Receipt Number:</label>
                    <input type="text" id="receiptNumber" name="receiptNumber">
                </div>
                
                <div class="form-group">
                    <label for="remarks">Remarks:</label>
                    <textarea id="remarks" name="remarks" rows="3"></textarea>
                </div>
                
                <div class="alert alert-info">
                    <strong>Note:</strong> Due amount will be automatically calculated and updated after this payment is recorded.
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-success">Record Payment</button>
                    <a href="<%= request.getContextPath() %>/admin/fee/view?id=<%= feeRecord.getFeeRecordId() %>" 
                       class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        function validatePayment() {
            var amount = parseFloat(document.getElementById('amount').value);
            var dueAmount = <%= feeRecord.getDueAmount() %>;
            
            if (amount > dueAmount) {
                alert('Payment amount cannot exceed due amount of ₹' + dueAmount);
                return false;
            }
            
            if (amount <= 0) {
                alert('Payment amount must be greater than zero');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>
