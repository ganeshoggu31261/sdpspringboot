<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Event</title>
</head>
<body>

<%@ include file="polinavbar.jsp" %>
 <h1>Add Events</h1>
 
 <form action="addevent" method ="post">
 
 
 <label for="title">Event Title:</label>
 <input type="text" id="title" name="title"required><br><br>
 
 <label for="description">Description:</label>
 <input type="text" id="description" name="description"required><br><br>
 
  <label for="constituency">Constituency:</label>
 <input type="text" id="constituency" name="constituency"required><br><br>
 
<label for="eventDate">Event Date:</label>
<input type="datetime-local" id="eventDate" name="eventDate"required><br><br> 

<button type="submit">Add Event</button>
 
 
 
 </form>
</body>
</html>