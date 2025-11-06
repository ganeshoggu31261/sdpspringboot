<%@page import="com.klef.jfsd.sdp.model.Politician"%>
<%@ page import="com.klef.jfsd.sdp.model.Citizen"%>
<%@ page import="com.klef.jfsd.sdp.model.Issue"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
Politician poli = (Politician) session.getAttribute("politician");
if(poli == null) {
    response.sendRedirect("polisessionexpiry");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Issue Details</title>
</head>
<body>

    <h2>View Submitted Issue</h2>
        <table>
        <tr>
            <th>Id</th>
            <th>AadharNo</th>
            <th>Name</th>
            <th>Constituency</th>
            <th>Address</th>
            <th>Problem</th>
        </tr>
        <c:forEach items="${issulist}" var="issu">
            <tr>
                <td><c:out value="${issu.rid}"/></td>
                <td><c:out value="${issu.adno}"/></td>
                <td><c:out value="${issu.name}"/></td>
                <td><c:out value="${issu.constituency}"/></td>
                <td><c:out value="${issu.address}"/></td>
                <td><c:out value="${issu.problem}"/></td>
                <td><a href="updateissue?id=${issu.rid}">View</a></td>
            </tr>
        </c:forEach>
    </table>
    
   <br>
</body>
</html>
