<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View All FeedBacks</title>
<style>
    /* Overall page styling */
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f7f7f7;
    }
    
    h3 {
        color: #333;
        font-size: 24px;
        font-weight: bold;
        text-decoration: underline;
        margin: 20px 0;
    }

    /* Center the table on the page */
    .feedback-table {
        width: 80%;
        margin: 20px auto;
        border-collapse: collapse;
        background-color: #ffffff;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    }

    /* Header styling */
    .feedback-table th {
        background-color: #335C81;
        color: white;
        padding: 12px;
        font-size: 16px;
        text-align: center;
    }

    /* Row styling */
    .feedback-table td {
        padding: 10px;
        text-align: center;
        color: #333;
        border-bottom: 1px solid #ddd;
    }

    /* Alternating row colors */
    .feedback-table tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    /* Hover effect */
    .feedback-table tr:hover {
        background-color: #e0f7fa;
        cursor: pointer;
    }

    /* Mobile responsiveness */
    @media (max-width: 768px) {
        .feedback-table {
            width: 100%;
            font-size: 14px;
        }
    }
</style>
</head>
<body>
<%@include file="polinavbar.jsp" %>
<h3 style="text-align: center;"><u>View All Feedback</u></h3>
<table class="feedback-table">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Problem</th>
        <th>Action</th>
        <th>Rating</th>
        <th>Comment</th>
    </tr>
    <c:forEach items="${fblist}" var="feedback">
        <tr>
            <td><c:out value="${feedback.fid}"/></td>
            <td><c:out value="${feedback.name}"/></td>
            <td><c:out value="${feedback.problem}"/></td>
            <td><c:out value="${feedback.action}"/></td>
            <td><c:out value="${feedback.rating}"/></td>
            <td><c:out value="${feedback.comment}"/></td>
        </tr>
    </c:forEach>
</table>

</body>
</html>