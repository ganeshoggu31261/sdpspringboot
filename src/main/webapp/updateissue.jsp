<%@page import="com.klef.jfsd.sdp.model.Politician"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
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
<title>Update Solution</title>
</head>
<body>
<h2>Solution Updated</h2>
<c:out value="${msg}"></c:out>
<label>Aadhaar No:</label><br>
<c:out value="${issue.adno}"></c:out><br>
<label>Name:</label><br>
<c:out value="${issue.name}"></c:out><br>
<label>Constituency:</label><br>
<c:out value="${issue.constituency}"></c:out><br>
<label>Address:</label><br>
<c:out value="${issue.address}"></c:out><br>
<label>Problem:</label><br>
<c:out value="${issue.problem}"></c:out><br><br/>
<form method="post" action="submitsolution">
<input type="hidden" name="rid" value="${issue.rid}"/>
<label for="soluton">Solution:</label><br>
<textarea id="solution" name="solution" rows="3" cols="20" required><c:out value="${issue.solution}"></c:out></textarea><br><br>
<button type="submit">Submit</button>
</form>
</body>
</html>