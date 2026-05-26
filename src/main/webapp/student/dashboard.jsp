<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="com.college.dao.FeeRecordDAO" %>
<%@ page import="com.college.service.FeeService" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect(request.getContextPath() + "/student/login.jsp");
        return;
    }
    
    FeeRecordDAO feeRecordDAO = new FeeRecordDAO();
    List<FeeRecord> feeRecords = feeRecordDAO.getFeeRecordsByStudent(student.getStudentId());
    
    FeeService feeService = new FeeService();
    BigDecimal totalDues = feeService.calculateTotalDues(student.getStudentId());
    BigDecimal totalPaid = feeService.calculateTotalPaid(student.getStudentId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="dashboard-header">
            <h1>Student Dashboard</h1>
            <p>Welcome, <%= student.getName() %></p>
        </div>
        
        <div class="student-info-card">
            <h2>My Information</h2>
            <p><strong>Enrollment Number:</strong> <%= student.getEnrollmentNumber() %></p>
            <p><strong>Course:</strong> <%= student.getCourse() %></p>
            <p><strong>Year:</strong> <%= student.getYearOfStudy() %></p>
            <p><strong>Email:</strong> <%= student.getEmail() %></p>
        </div>
        
        <div class="summary-cards">
            <div class="summary-card">
                <h3>Total Paid</h3>
                <p class="amount text-success">₹<%= totalPaid %></p>
            </div>
            <div class="summary-card">
                <h3>Total Dues</h3>
                <p class="amount text-danger">₹<%= totalDues %></p>
            </div>
            <div class="summary-card">
                <h3>Fee Records</h3>
                <p class="amount"><%= feeRecords != null ? feeRecords.size() : 0 %></p>
            </div>
        </div>
        
        <div class="section">
            <h2>My Fee Status</h2>
            
            <% if (feeRecords != null && !feeRecords.isEmpty()) { %>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Academic Year</th>
                            <th>Semester</th>
                            <th>Total Fees</th>
                            <th>Amount Paid</th>
                            <th>Due Amount</th>
                            <th>Status</th>
                            <th>Last Payment</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (FeeRecord record : feeRecords) { %>
                        <tr>
                            <td><%= record.getAcademicYear() %></td>
                            <td><%= record.getSemester() %></td>
                            <td>₹<%= record.getTotalFees() %></td>
                            <td class="text-success">₹<%= record.getAmountPaid() %></td>
                            <td class="<%= record.getDueAmount().compareTo(BigDecimal.ZERO) > 0 ? "text-danger" : "text-success" %>">
                                ₹<%= record.getDueAmount() %>
                            </td>
                            <td><span class="badge badge-<%= record.getStatus().toLowerCase() %>"><%= record.getStatus() %></span></td>
                            <td><%= record.getLastPaymentDate() != null ? new java.text.SimpleDateFormat("dd-MMM-yyyy").format(record.getLastPaymentDate()) : "N/A" %></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/student/payment-history.jsp?feeRecordId=<%= record.getFeeRecordId() %>" 
                                   class="btn btn-sm btn-info">View Details</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <p class="text-muted">No fee records found for your account.</p>
            <% } %>
        </div>
    </div>
</body>
</html>
