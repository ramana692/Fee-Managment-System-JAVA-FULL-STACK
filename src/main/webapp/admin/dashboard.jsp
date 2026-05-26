<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Student Fee Management</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="dashboard-header">
            <h1>Admin Dashboard</h1>
            <p>Welcome, <%= admin.getFullName() %> (<%= admin.getRole() %>)</p>
        </div>
        
        <div class="dashboard-grid">
            <div class="dashboard-card">
                <h3>Student Management</h3>
                <p>Add, update, and manage student records</p>
                <a href="<%= request.getContextPath() %>/admin/student/" class="btn btn-primary">Manage Students</a>
            </div>
            
            <div class="dashboard-card">
                <h3>Fee Records</h3>
                <p>Create and manage fee records for students</p>
                <a href="<%= request.getContextPath() %>/admin/fee/" class="btn btn-primary">Manage Fee Records</a>
            </div>
            
            <div class="dashboard-card">
                <h3>Payments</h3>
                <p>Record payments and track transactions</p>
                <a href="<%= request.getContextPath() %>/admin/fee/" class="btn btn-primary">Process Payments</a>
            </div>
            
            <div class="dashboard-card">
                <h3>Reports</h3>
                <p>Generate fee status and collection reports</p>
                <a href="<%= request.getContextPath() %>/admin/report?type=summary" class="btn btn-primary">View Reports</a>
            </div>
        </div>
        
        <div class="quick-stats">
            <h2>Quick Actions</h2>
            <ul class="action-list">
                <li><a href="<%= request.getContextPath() %>/admin/student/add">Add New Student</a></li>
                <li><a href="<%= request.getContextPath() %>/admin/fee/add">Create Fee Record</a></li>
                <li><a href="<%= request.getContextPath() %>/admin/report?type=pending">View Pending Dues</a></li>
                <li><a href="<%= request.getContextPath() %>/admin/report?type=all">View All Fee Records</a></li>
            </ul>
        </div>
    </div>
</body>
</html>
