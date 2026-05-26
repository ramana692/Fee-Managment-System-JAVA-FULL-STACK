<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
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
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Edit Student</h1>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <div class="form-container">
            <form action="<%= request.getContextPath() %>/admin/student/edit" method="post">
                <input type="hidden" name="id" value="<%= student.getStudentId() %>">
                
                <div class="form-group">
                    <label for="name">Full Name: *</label>
                    <input type="text" id="name" name="name" value="<%= student.getName() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Enrollment Number:</label>
                    <input type="text" value="<%= student.getEnrollmentNumber() %>" disabled>
                    <small class="form-text">Enrollment number cannot be changed</small>
                </div>
                
                <div class="form-group">
                    <label for="email">Email: *</label>
                    <input type="email" id="email" name="email" value="<%= student.getEmail() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone:</label>
                    <input type="tel" id="phone" name="phone" value="<%= student.getPhone() != null ? student.getPhone() : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="course">Course: *</label>
                    <input type="text" id="course" name="course" value="<%= student.getCourse() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="yearOfStudy">Year of Study: *</label>
                    <select id="yearOfStudy" name="yearOfStudy" required>
                        <option value="">-- Select Year --</option>
                        <option value="1" <%= student.getYearOfStudy() == 1 ? "selected" : "" %>>1st Year</option>
                        <option value="2" <%= student.getYearOfStudy() == 2 ? "selected" : "" %>>2nd Year</option>
                        <option value="3" <%= student.getYearOfStudy() == 3 ? "selected" : "" %>>3rd Year</option>
                        <option value="4" <%= student.getYearOfStudy() == 4 ? "selected" : "" %>>4th Year</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-warning">Update Student</button>
                    <a href="<%= request.getContextPath() %>/admin/student/" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
