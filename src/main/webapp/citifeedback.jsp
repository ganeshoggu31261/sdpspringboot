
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
    <h2>FeedBack Form</h2>
   <form method="post" action="submitfdback">
  <table align="center" style="height:200px">
    <tr>
      <td><label for="name">Name:</label></td>
      <td><input type="text" id="name" name="name" value=<%=citi.getName() %> required></td>
    </tr>
    <tr>
      <td><label>Describe Problem</label></td>
      <td><textarea name="problem" rows="3" cols="30" required></textarea></td>
    </tr>
    <tr>
      <td><label>Action Status</label></td>
      <td>
        <select name="action" required>
          <option value="">--Select Action Status--</option>
          <option value="Satisfied">Satisfied</option>
          <option value="Unsatisfied">Unsatisfied</option>
        </select>
      </td>
    </tr>
    <tr>
    <tr>
      <td><label>Provide Rating</label></td>
      <td>
        <select name="rating" required>
          <option value="">--Select Rating--</option>
          <option value="1">1 - Poor</option>
          <option value="2">2 - Fair</option>
          <option value="3">3 - Good</option>
          <option value="4">4 - Very Good</option>
          <option value="5">5 - Excellent</option>
        </select>
      </td>
    </tr>
    <tr>
      <td><label>Additional Comment</label></td>
      <td><textarea name="comment" rows="4" cols="30"></textarea></td>
    </tr>
    <tr align="center">
      <td><input type="submit" name="Submit" class="button"></td>
      <td><input type="reset" name="Clear" class="button"></td>
    </tr>
  </table>
</form>
   
</body>
</html>
