<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.entity.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
%>
<nav class="navbar">
    <div class="nav-container">
        <div class="nav-brand">
            <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">Fee Management System</a>
        </div>
        
        <ul class="nav-menu">
            <li><a href="<%= request.getContextPath() %>/admin/dashboard.jsp">Dashboard</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/student/">Students</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/fee/">Fee Records</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/report?type=summary">Reports</a></li>
            <li class="nav-user">
                <span><%= admin.getFullName() %></span>
                <a href="<%= request.getContextPath() %>/admin/logout" class="btn btn-logout">Logout</a>
            </li>
        </ul>
    </div>
</nav>
