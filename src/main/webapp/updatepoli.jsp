<%@page import="com.klef.jfsd.sdp.model.Politician"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
    
<%
Politician poli  = (Politician) session.getAttribute("politician");
if(poli==null)
{
	response.sendRedirect("polisessionexpiry");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
  <%@include file="polinavbar.jsp" %>
  
  <h4 align="center" style="color:red">
      <c:out value="${message}"></c:out>
  </h4>
  
  <h3 style="text-align: center;"><u>Update Politician Profile</u></h3>
  <div class="form-container">
      <form method="post" action="updatepoliprofile">
          <table>
              <tr>
                  <td><label for="pid">Politician ID</label></td>
                  <td><input type="number" id="pid" name="pid" readonly value="<%= poli.getId() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="pname">Enter Name</label></td>
                  <td><input type="text" id="pname" name="pname" value="<%= poli.getName() %>" required/></td>
              </tr>
              <tr>
                  <td><label>Select Gender</label></td>
                  <td>
                      <input type="radio" id="male" name="pgender" value="Male" <%= poli.getGender().equals("Male") ? "checked" : "" %> required/>
                      <label for="male">Male</label>
                      <input type="radio" id="female" name="pgender" value="Female" <%= poli.getGender().equals("Female") ? "checked" : "" %> required/>
                      <label for="female">Female</label>
                      <input type="radio" id="others" name="pgender" value="Others" <%= poli.getGender().equals("Others") ? "checked" : "" %> required/>
                      <label for="others">Others</label>
                  </td>
              </tr>
             
              <tr>
                  <td><label for="pconstituency">Enter Constituency</label></td>
                  <td><input type="text" id="pconstituency" name="pconstituency" value="<%= poli.getConstituency() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="pcontact">Enter Contact</label></td>
                  <td><input type="text" id="pcontact" name="pcontact" value="<%= poli.getContact() %>" required/></td>
              </tr>
               <tr>
                  <td><label for="pdob">Enter Date of Birth</label></td>
                  <td><input type="date" id="pdob" name="pdob" value="<%= poli.getDateofbirth() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="peducation">Enter Education</label></td>
                  <td><input type="text" id="peducation" name="peducation" value="<%= poli.getEducation() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="pparty">Enter Party</label></td>
                  <td><input type="text" id="pparty" name="pparty" value="<%= poli.getParty() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="ppreviousposition">Enter Previous Position</label></td>
                  <td><input type="text" id="ppreviousposition" name="ppreviousposition" value="<%= poli.getPreviousposition() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="ppresentposition">Enter Present Position</label></td>
                  <td><input type="text" id="ppresentposition" name="ppresentposition" value="<%= poli.getPresentposition() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="pstate">Enter State</label></td>
                  <td><input type="text" id="pstate" name="pstate" value="<%= poli.getState() %>" required/></td>
              </tr>
              <tr>
                  <td><label for="ppassword">Enter Password</label></td>
                  <td><input type="password" id="ppassword" name="ppassword" value="<%= poli.getPassword() %>" required/></td>
              </tr>
              <tr>
                  <td colspan="2" class="button-container">
                      <input type="submit" value="Update"/>
                      <input type="reset" value="Clear"/>
                  </td>
              </tr>
          </table>
      </form>
  </div>
</body>
</html>

