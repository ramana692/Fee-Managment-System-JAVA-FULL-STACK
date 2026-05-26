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
    String reportTitle = (String) request.getAttribute("reportTitle");
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= reportTitle %> - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1><%= reportTitle %></h1>
            <div class="header-actions">
                <button onclick="window.print()" class="btn btn-primary">Print Report</button>
                <a href="<%= request.getContextPath() %>/admin/report?type=summary" class="btn btn-info">Summary</a>
                <a href="<%= request.getContextPath() %>/admin/dashboard.jsp" class="btn btn-secondary">Back</a>
            </div>
        </div>
        
        <div class="report-container">
            <% if (feeRecords != null && !feeRecords.isEmpty()) { %>
                <p class="record-count">Total Records: <%= feeRecords.size() %></p>
                
                <table class="data-table report-table">
                    <thead>
                        <tr>
                            <th>S.No.</th>
                            <th>Student Name</th>
                            <th>Enrollment No.</th>
                            <th>Course</th>
                            <th>Academic Year</th>
                            <th>Semester</th>
                            <th>Total Fees</th>
                            <th>Paid</th>
                            <th>Due</th>
                            <th>Status</th>
                            <th>Last Payment</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        int sno = 1;
                        for (FeeRecord record : feeRecords) { %>
                        <tr>
                            <td><%= sno++ %></td>
                            <td><%= record.getStudent().getName() %></td>
                            <td><%= record.getStudent().getEnrollmentNumber() %></td>
                            <td><%= record.getStudent().getCourse() %></td>
                            <td><%= record.getAcademicYear() %></td>
                            <td><%= record.getSemester() %></td>
                            <td>₹<%= record.getTotalFees() %></td>
                            <td class="text-success">₹<%= record.getAmountPaid() %></td>
                            <td class="<%= record.getDueAmount().compareTo(java.math.BigDecimal.ZERO) > 0 ? "text-danger" : "" %>">
                                ₹<%= record.getDueAmount() %>
                            </td>
                            <td><span class="badge badge-<%= record.getStatus().toLowerCase() %>"><%= record.getStatus() %></span></td>
                            <td><%= record.getLastPaymentDate() != null ? sdf.format(record.getLastPaymentDate()) : "N/A" %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <p class="text-muted">No records found for this report.</p>
            <% } %>
        </div>
    </div>
    
    <style>
        @media print {
            .navbar, .header-actions, .btn {
                display: none;
            }
            .container {
                width: 100%;
                max-width: 100%;
            }
        }
    </style>
</body>
</html>
