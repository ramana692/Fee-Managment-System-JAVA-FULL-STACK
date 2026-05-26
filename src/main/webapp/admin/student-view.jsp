<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
<%@ page import="com.college.entity.FeeRecord" %>
<%@ page import="com.college.dao.FeeRecordDAO" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    Student student = (Student) request.getAttribute("student");
    if (student == null) {
        response.sendRedirect(request.getContextPath() + "/admin/student/");
        return;
    }
    
    FeeRecordDAO feeRecordDAO = new FeeRecordDAO();
    List<FeeRecord> feeRecords = feeRecordDAO.getFeeRecordsByStudent(student.getStudentId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Student - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Student Details</h1>
            <div class="header-actions">
                <a href="<%= request.getContextPath() %>/admin/student/edit?id=<%= student.getStudentId() %>" class="btn btn-warning">Edit</a>
                <a href="<%= request.getContextPath() %>/admin/fee/add" class="btn btn-success">Add Fee Record</a>
                <a href="<%= request.getContextPath() %>/admin/student/" class="btn btn-secondary">Back</a>
            </div>
        </div>
        
        <div class="detail-container">
            <h2>Personal Information</h2>
            <table class="detail-table">
                <tr>
                    <th>Student ID:</th>
                    <td><%= student.getStudentId() %></td>
                </tr>
                <tr>
                    <th>Name:</th>
                    <td><%= student.getName() %></td>
                </tr>
                <tr>
                    <th>Enrollment Number:</th>
                    <td><%= student.getEnrollmentNumber() %></td>
                </tr>
                <tr>
                    <th>Email:</th>
                    <td><%= student.getEmail() %></td>
                </tr>
                <tr>
                    <th>Phone:</th>
                    <td><%= student.getPhone() != null ? student.getPhone() : "N/A" %></td>
                </tr>
                <tr>
                    <th>Course:</th>
                    <td><%= student.getCourse() %></td>
                </tr>
                <tr>
                    <th>Year of Study:</th>
                    <td><%= student.getYearOfStudy() %></td>
                </tr>
                <tr>
                    <th>Status:</th>
                    <td>
                        <span class="badge <%= student.getIsActive() ? "badge-paid" : "badge-unpaid" %>">
                            <%= student.getIsActive() ? "Active" : "Inactive" %>
                        </span>
                    </td>
                </tr>
            </table>
            
            <h2>Fee Records</h2>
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
                            <td class="<%= record.getDueAmount().compareTo(java.math.BigDecimal.ZERO) > 0 ? "text-danger" : "text-success" %>">
                                ₹<%= record.getDueAmount() %>
                            </td>
                            <td><span class="badge badge-<%= record.getStatus().toLowerCase() %>"><%= record.getStatus() %></span></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/admin/fee/view?id=<%= record.getFeeRecordId() %>" 
                                   class="btn btn-sm btn-info">View</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <p class="text-muted">No fee records found for this student.</p>
                <a href="<%= request.getContextPath() %>/admin/fee/add" class="btn btn-primary">Create Fee Record</a>
            <% } %>
        </div>
    </div>
</body>
</html>
