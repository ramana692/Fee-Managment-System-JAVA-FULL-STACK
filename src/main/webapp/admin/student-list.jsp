<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Students</h1>
            <a href="<%= request.getContextPath() %>/admin/student/add" class="btn btn-primary">Add New Student</a>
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
                        <th>Enrollment No.</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Course</th>
                        <th>Year</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (students != null && !students.isEmpty()) {
                        for (Student student : students) { %>
                        <tr>
                            <td><%= student.getStudentId() %></td>
                            <td><%= student.getEnrollmentNumber() %></td>
                            <td><%= student.getName() %></td>
                            <td><%= student.getEmail() %></td>
                            <td><%= student.getPhone() %></td>
                            <td><%= student.getCourse() %></td>
                            <td><%= student.getYearOfStudy() %></td>
                            <td>
                                <span class="badge <%= student.getIsActive() ? "badge-paid" : "badge-unpaid" %>">
                                    <%= student.getIsActive() ? "Active" : "Inactive" %>
                                </span>
                            </td>
                            <td class="action-buttons">
                                <a href="<%= request.getContextPath() %>/admin/student/view?id=<%= student.getStudentId() %>" class="btn btn-sm btn-info">View</a>
                                <a href="<%= request.getContextPath() %>/admin/student/edit?id=<%= student.getStudentId() %>" class="btn btn-sm btn-warning">Edit</a>
                            </td>
                        </tr>
                    <% }
                    } else { %>
                        <tr>
                            <td colspan="9" class="text-center">No students found</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
