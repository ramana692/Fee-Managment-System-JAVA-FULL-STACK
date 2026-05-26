<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    List<FeeRecord> feeRecords = (List<FeeRecord>) request.getAttribute("feeRecords");
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fee Records - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Fee Records</h1>
            <a href="<%= request.getContextPath() %>/admin/fee/add" class="btn btn-primary">Add New Fee Record</a>
        </div>
        
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                Operation completed successfully!
            </div>
        <% } %>
        
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student Name</th>
                        <th>Enrollment No.</th>
                        <th>Course</th>
                        <th>Academic Year</th>
                        <th>Semester</th>
                        <th>Total Fees</th>
                        <th>Amount Paid</th>
                        <th>Due Amount</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (feeRecords != null && !feeRecords.isEmpty()) {
                        for (FeeRecord record : feeRecords) { %>
                        <tr>
                            <td><%= record.getFeeRecordId() %></td>
                            <td><%= record.getStudent().getName() %></td>
                            <td><%= record.getStudent().getEnrollmentNumber() %></td>
                            <td><%= record.getStudent().getCourse() %></td>
                            <td><%= record.getAcademicYear() %></td>
                            <td><%= record.getSemester() %></td>
                            <td>₹<%= record.getTotalFees() %></td>
                            <td>₹<%= record.getAmountPaid() %></td>
                            <td class="<%= record.getDueAmount().compareTo(java.math.BigDecimal.ZERO) > 0 ? "text-danger" : "" %>">
                                ₹<%= record.getDueAmount() %>
                            </td>
                            <td><span class="badge badge-<%= record.getStatus().toLowerCase() %>"><%= record.getStatus() %></span></td>
                            <td class="action-buttons">
                                <a href="<%= request.getContextPath() %>/admin/fee/view?id=<%= record.getFeeRecordId() %>" class="btn btn-sm btn-info">View</a>
                                <a href="<%= request.getContextPath() %>/admin/fee/edit?id=<%= record.getFeeRecordId() %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="<%= request.getContextPath() %>/admin/payment/add?feeRecordId=<%= record.getFeeRecordId() %>" class="btn btn-sm btn-success">Add Payment</a>
                            </td>
                        </tr>
                    <% }
                    } else { %>
                        <tr>
                            <td colspan="11" class="text-center">No fee records found</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
