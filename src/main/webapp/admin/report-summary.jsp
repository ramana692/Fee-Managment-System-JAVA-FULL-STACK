<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.math.BigDecimal" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    
    Map<String, BigDecimal> summary = (Map<String, BigDecimal>) request.getAttribute("summary");
    Map<String, Integer> statusCount = (Map<String, Integer>) request.getAttribute("statusCount");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Collection Summary Report - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1><%= request.getAttribute("reportTitle") %></h1>
            <div class="header-actions">
                <a href="<%= request.getContextPath() %>/admin/report?type=all" class="btn btn-info">All Records</a>
                <a href="<%= request.getContextPath() %>/admin/report?type=pending" class="btn btn-warning">Pending Dues</a>
                <a href="<%= request.getContextPath() %>/admin/dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
            </div>
        </div>
        
        <div class="report-summary">
            <h2>Financial Summary</h2>
            <div class="summary-cards">
                <div class="summary-card">
                    <h3>Total Fees</h3>
                    <p class="amount text-primary">₹<%= summary.get("totalFees") %></p>
                </div>
                <div class="summary-card">
                    <h3>Total Collected</h3>
                    <p class="amount text-success">₹<%= summary.get("totalCollected") %></p>
                </div>
                <div class="summary-card">
                    <h3>Total Pending</h3>
                    <p class="amount text-danger">₹<%= summary.get("totalPending") %></p>
                </div>
            </div>
            
            <h2>Status-wise Breakdown</h2>
            <div class="summary-cards">
                <div class="summary-card status-paid">
                    <h3>Fully Paid</h3>
                    <p class="amount"><%= statusCount.get("PAID") %> Records</p>
                </div>
                <div class="summary-card status-partial">
                    <h3>Partially Paid</h3>
                    <p class="amount"><%= statusCount.get("PARTIAL") %> Records</p>
                </div>
                <div class="summary-card status-unpaid">
                    <h3>Unpaid</h3>
                    <p class="amount"><%= statusCount.get("UNPAID") %> Records</p>
                </div>
            </div>
            
            <div class="collection-rate">
                <% 
                    BigDecimal totalFees = summary.get("totalFees");
                    BigDecimal totalCollected = summary.get("totalCollected");
                    double collectionRate = 0;
                    if (totalFees.compareTo(BigDecimal.ZERO) > 0) {
                        collectionRate = totalCollected.divide(totalFees, 4, BigDecimal.ROUND_HALF_UP)
                                       .multiply(new BigDecimal(100)).doubleValue();
                    }
                %>
                <h3>Collection Rate: <%= String.format("%.2f", collectionRate) %>%</h3>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: <%= collectionRate %>%"></div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
