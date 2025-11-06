
<%@page import="com.klef.jfsd.sdp.model.Citizen"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
Citizen citi = (Citizen) session.getAttribute("citi");
if(citi==null)
{
	response.sendRedirect("citisessionexpiry");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issue Submission Form</title>
</head>
<body>
    <h2>Submit an Issue</h2>
    <form method="post" action="submitissue" >
        <label for="adno">Addhar No:</label><br>
        <input type="number" id="adno" name="adno" value=<%=citi.getAadhaarno() %> required><br><br>

        <label for="name">Name:</label><br>
        <input type="text" id="name" name="name" value=<%=citi.getName() %> required><br><br>

        <label for="constituency">Constituency:</label><br>
        <input type="text" id="constituency" name="constituency" value=<%=citi.getConstituency() %> required><br><br>

        <label for="address">Address:</label><br>
        <textarea id="address" name="address" rows="3" cols="30" value=<%=citi.getAddress() %> required></textarea><br><br>

        <label for="problem">Problem:</label><br>
        <textarea id="problem" name="problem" rows="3" cols="30" required></textarea><br><br>


        <input type="submit" value="Submit Issue">
    </form>
</body>
</html>
