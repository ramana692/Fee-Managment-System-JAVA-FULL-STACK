<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect(request.getContextPath() + "/student/login.jsp");
        return;
    }
%>
<nav class="navbar navbar-student">
    <div class="nav-container">
        <div class="nav-brand">
            <a href="<%= request.getContextPath() %>/student/dashboard.jsp">Student Portal</a>
        </div>
        
        <ul class="nav-menu">
            <li><a href="<%= request.getContextPath() %>/student/dashboard.jsp">Dashboard</a></li>
            <li class="nav-user">
                <span><%= student.getName() %></span>
                <a href="<%= request.getContextPath() %>/student/logout" class="btn btn-logout">Logout</a>
            </li>
        </ul>
    </div>
</nav>
