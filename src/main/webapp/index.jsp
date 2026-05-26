<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Fee Management System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <div class="container">
        <div class="welcome-section">
            <h1>Student Fee Management System</h1>
            <p>Manage student fees efficiently with real-time tracking</p>
            
            <div class="login-options">
                <div class="login-card">
                    <h2>Admin Login</h2>
                    <p>Manage fee records, payments, and generate reports</p>
                    <a href="<%= request.getContextPath() %>/admin/login.jsp" class="btn btn-primary">Login as Admin</a>
                </div>
                
                <div class="login-card">
                    <h2>Student Login</h2>
                    <p>View your fee status and payment history</p>
                    <a href="<%= request.getContextPath() %>/student/login.jsp" class="btn btn-success">Login as Student</a>
                </div>
            </div>
        </div>
        
        <div class="features">
            <h2>Features</h2>
            <ul>
                <li>Complete CRUD operations for fee records</li>
                <li>Auto-calculate due amount on new payments</li>
                <li>Student payment history tracking</li>
                <li>Generate comprehensive reports</li>
                <li>Real-time fee status updates</li>
            </ul>
        </div>
    </div>
</body>
</html>
