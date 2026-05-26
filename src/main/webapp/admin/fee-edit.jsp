<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.FeeRecord" %>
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
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Fee Record - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Edit Fee Record</h1>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <div class="form-container">
            <form action="<%= request.getContextPath() %>/admin/fee/edit" method="post">
                <input type="hidden" name="id" value="<%= feeRecord.getFeeRecordId() %>">
                
                <div class="form-group">
                    <label>Student:</label>
                    <input type="text" value="<%= feeRecord.getStudent().getName() %> (<%= feeRecord.getStudent().getEnrollmentNumber() %>)" disabled>
                </div>
                
                <div class="form-group">
                    <label for="academicYear">Academic Year: *</label>
                    <input type="text" id="academicYear" name="academicYear" 
                           value="<%= feeRecord.getAcademicYear() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="semester">Semester: *</label>
                    <select id="semester" name="semester" required>
                        <option value="">-- Select Semester --</option>
                        <option value="Semester 1" <%= "Semester 1".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 1</option>
                        <option value="Semester 2" <%= "Semester 2".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 2</option>
                        <option value="Semester 3" <%= "Semester 3".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 3</option>
                        <option value="Semester 4" <%= "Semester 4".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 4</option>
                        <option value="Semester 5" <%= "Semester 5".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 5</option>
                        <option value="Semester 6" <%= "Semester 6".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 6</option>
                        <option value="Semester 7" <%= "Semester 7".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 7</option>
                        <option value="Semester 8" <%= "Semester 8".equals(feeRecord.getSemester()) ? "selected" : "" %>>Semester 8</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="totalFees">Total Fees (₹): *</label>
                    <input type="number" id="totalFees" name="totalFees" 
                           value="<%= feeRecord.getTotalFees() %>" step="0.01" min="0" required>
                    <small class="form-text">Note: Due amount will be auto-calculated based on this value</small>
                </div>
                
                <div class="form-group">
                    <label for="remarks">Remarks:</label>
                    <textarea id="remarks" name="remarks" rows="3"><%= feeRecord.getRemarks() != null ? feeRecord.getRemarks() : "" %></textarea>
                </div>
                
                <div class="info-box">
                    <p><strong>Current Status:</strong></p>
                    <p>Amount Paid: ₹<%= feeRecord.getAmountPaid() %></p>
                    <p>Due Amount: ₹<%= feeRecord.getDueAmount() %></p>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-warning">Update Fee Record</button>
                    <a href="<%= request.getContextPath() %>/admin/fee/view?id=<%= feeRecord.getFeeRecordId() %>" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
