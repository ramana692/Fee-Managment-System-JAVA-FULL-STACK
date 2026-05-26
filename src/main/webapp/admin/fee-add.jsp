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
    <title>Add Fee Record - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1>Add New Fee Record</h1>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <div class="form-container">
            <form action="<%= request.getContextPath() %>/admin/fee/add" method="post">
                <div class="form-group">
                    <label for="studentId">Select Student: *</label>
                    <select id="studentId" name="studentId" required>
                        <option value="">-- Select Student --</option>
                        <% if (students != null) {
                            for (Student student : students) { %>
                            <option value="<%= student.getStudentId() %>">
                                <%= student.getName() %> (<%= student.getEnrollmentNumber() %>) - <%= student.getCourse() %>
                            </option>
                        <% }
                        } %>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="academicYear">Academic Year: *</label>
                    <input type="text" id="academicYear" name="academicYear" 
                           placeholder="e.g., 2023-2024" required>
                </div>
                
                <div class="form-group">
                    <label for="semester">Semester: *</label>
                    <select id="semester" name="semester" required>
                        <option value="">-- Select Semester --</option>
                        <option value="Semester 1">Semester 1</option>
                        <option value="Semester 2">Semester 2</option>
                        <option value="Semester 3">Semester 3</option>
                        <option value="Semester 4">Semester 4</option>
                        <option value="Semester 5">Semester 5</option>
                        <option value="Semester 6">Semester 6</option>
                        <option value="Semester 7">Semester 7</option>
                        <option value="Semester 8">Semester 8</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="totalFees">Total Fees (₹): *</label>
                    <input type="number" id="totalFees" name="totalFees" 
                           step="0.01" min="0" required>
                </div>
                
                <div class="form-group">
                    <label for="remarks">Remarks:</label>
                    <textarea id="remarks" name="remarks" rows="3"></textarea>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">Create Fee Record</button>
                    <a href="<%= request.getContextPath() %>/admin/fee/" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
