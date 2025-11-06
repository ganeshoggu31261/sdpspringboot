<%@ page import="com.klef.jfsd.sdp.model.Citizen"%>
<%@ page import="com.klef.jfsd.sdp.model.Issue"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
Citizen citi = (Citizen) session.getAttribute("citi");
if (citi == null) {
    response.sendRedirect("citisessionexpiry");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Issues</title>
</head>
<body>

    <h2>View Submitted Issues</h2>
    
    <table border="1">
        <tr>
            <th>Id</th>
            <th>Aadhaar Number</th>
            <th>Name</th>
            <th>Constituency</th>
            <th>Address</th>
            <th>Problem</th>
            <th>Solution</th>
        </tr>
        
        <c:forEach items="${issulist}" var="issu">
            <tr>
                <td><c:out value="${issu.rid}"/></td>
                <td><c:out value="${issu.adno}"/></td>
                <td><c:out value="${issu.name}"/></td>
                <td><c:out value="${issu.constituency}"/></td>
                <td><c:out value="${issu.address}"/></td>
                <td><c:out value="${issu.problem}"/></td>
                <td><c:out value="${issu.solution}"/></td>
                
            </tr>
        </c:forEach>
        
    </table>
    
</body>
</html>
